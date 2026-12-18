Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602705;
	b=lYIBjog7/QF/dps71c4Kz9ec79E/mQ38uHzc8Gt/jnDSCdhIxDGovh4HLDX8/UE4h3vJ
	 kvy9neZYln46vzJsZPOG6Um3aVP6xVKqWPJZH4sTeF4vyuqBy02tpcDimlYgNq2pEiz+Q
	 p4PWD0Ykm1ElMC/Mkc7VnxykFggE+abo1vAXc+lBfMkWehIa9IDiyfRuag7CTw34T1UvF
	 4wbrFW9u6AZxGE7h0PSNFglo9vO8nl+yJKafN8WrXpE7qeL3tPWNYVEz1Nz8s7P3webHm
	 BIMp5DxKtLuJ3mKhlSmls/1DrdaviL0yenGXUnljiKk0tYJ+pTuWFCFratfi74J7eNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602705;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/Ad126rKwAQzyuJw+Y1lGwJkJySMSjBSvEEdFG1fU1Y=;
	b=s5yuXNvaP00nDroLjy0bCyysilvbYOQDPCuTciieshXyclslgDtPIgVDSP6f+QxbDz2K
	 w+3PoQEX1tlc8Z/tk8b8DfwFYKpBg59EPUAXelx/NmLT0OOBHYn00KUj+NRyHwvYo50Er
	 GK05DTGFuEmMuhl24TIrI4wQ8gimsEbariliD32a+bix6azqhmVvS5JF+ca+m+30YxUjW
	 noL+YUl/MG9aFpMvuQPClQD3qqTd5rxmUAaU5FHTtz95TIrBP0KFt0+2hAMaCvWR6h8TJ
	 u0+uNukiGnKYgreeL8LRnkOV8iYM3kiXFXrxdnyQ8MLfWLESaJMy92KEgKfXrtM49TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="tW/ZsLNK";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76A31606A685
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 14:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A31606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tW/ZsLNK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 823A51476;
	Fri, 18 Dec 2026 06:04:59 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.197.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 4DF953F632;
	Fri, 18 Dec 2026 06:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797602702; bh=FYUOtxE57CruB1KGuB2DAhVroXrf9dITqsk68B208IU=;
	h=From:To:Cc:Subject:Date:From;
	b=tW/ZsLNKX3M8s3IsaJcSEqqMTYwB09ps9HlRIUlqgj1g+fm9g8EUr6+mNFkICAnN4
	 JRitC0nn2PlCbD9L3SGbQ+Oj4OiFL17T7otuFqOQAD1VZarELCXLAxqWy85+Edl/wx
	 pXN3VyiOOaAbzmn5x5XfmBdWYzXF6qIf1+sGXMB0=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: selftests: arm64: Test pre-fault -EINTR and 32-bit EL1 SEA before first run
Date: Fri, 18 Dec 2026 14:04:34 +0000
Message-Id: <20261218140434.2101122-1-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Extend nv_pre_fault_memory_test with two cases before the first KVM_RUN:

- KVM_PRE_FAULT_MEMORY with a pending SIGALRM (including before SVE
  finalisation), checking that -EINTR leaves range.gpa and range.size
  unchanged and the vCPU usable afterwards.
- KVM_SET_VCPU_EVENTS injecting an SEA on a 32-bit EL1 vCPU, checking
  that the AArch32 data abort is committed instead of dropped under VHE
  or nVHE, and that all-zero events remain a no-op on a separate vCPU.

Suggested-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Jia He <justin.he@arm.com>
---
Tested on:
- Neoverse-N2 (VHE, SVE): EL1 -EINTR hit; pre-finalisation SVE -EINTR
  window missed (skipped).
- QEMU TCG (VHE and nVHE, AArch32 EL1, SVE): EL1 -EINTR, pre-finalisation
  SVE -EINTR, and 32-bit SEA all hit and pass.
Based on kvmarm-fixes-7.4-4.

 .../kvm/arm64/nv_pre_fault_memory_test.c      | 198 +++++++++++++++++-
 1 file changed, 197 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c b/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
index 00a669897df7..b8aa625dab8e 100644
--- a/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
+++ b/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
@@ -6,6 +6,8 @@
  */
 #include <pthread.h>
 #include <sched.h>
+#include <signal.h>
+#include <sys/time.h>
 
 #include "kvm_syscalls.h"
 #include "kvm_util.h"
@@ -20,6 +22,14 @@
 #define TEST_MEM_SIZE		SZ_2M
 #define TEST_MEM_GPA		SZ_1G
 
+#define PSR_AA32_MODE_MASK	0x0000001f
+#define PSR_AA32_MODE_SVC	0x00000013
+#define PSR_AA32_MODE_ABT	0x00000017
+#define COMPAT_LR_ABT		20
+#define AA32_DABT_VECT_OFFSET	0x10
+#define AA32_DABT_RET_OFFSET	8
+#define DFSR_FSC_EXTABT_NLPAE	0x08
+
 static void guest_el1_touch_and_done(void)
 {
 	u64 offset;
@@ -464,20 +474,206 @@ static void test_pre_first_run_set_events(void)
 	kvm_vm_free(vm);
 }
 
+static void sigalrm_handler(int sig)
+{
+}
+
+static int pre_fault_with_sigalrm(struct kvm_vcpu *vcpu,
+				  struct kvm_pre_fault_memory *range,
+				  unsigned long delay_us, int *err_out)
+{
+	struct itimerval it = { .it_value = { .tv_usec = delay_us } };
+	struct itimerval zero = { };
+	int ret;
+
+	TEST_ASSERT(!setitimer(ITIMER_REAL, &it, NULL), "setitimer failed");
+	ret = __vcpu_ioctl(vcpu, KVM_PRE_FAULT_MEMORY, range);
+	*err_out = errno;
+	TEST_ASSERT(!setitimer(ITIMER_REAL, &zero, NULL), "setitimer failed");
+	return ret;
+}
+
+static void test_pre_first_run_prefault_eintr(void)
+{
+	struct sigaction sa = { .sa_handler = sigalrm_handler };
+	struct sigaction old_sa;
+	size_t page_size = getpagesize();
+	sigset_t sigset, old_mask;
+	bool got_eintr = false;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	int i, ret, err;
+
+	pr_info("Testing pre-first-run KVM_PRE_FAULT_MEMORY with pending signal\n");
+	sigemptyset(&sa.sa_mask);
+	TEST_ASSERT(!sigaction(SIGALRM, &sa, &old_sa), "sigaction failed");
+
+	sigemptyset(&sigset);
+	sigaddset(&sigset, SIGALRM);
+	TEST_ASSERT(!pthread_sigmask(SIG_UNBLOCK, &sigset, &old_mask),
+		    "pthread_sigmask failed");
+
+	for (i = 0; i < 64; i++) {
+		struct kvm_pre_fault_memory range = {
+			.gpa = TEST_MEM_GPA,
+			.size = TEST_MEM_SIZE,
+		};
+
+		vm = setup_test_vm(false, false, guest_el1_touch_and_done, &vcpu);
+		ret = pre_fault_with_sigalrm(vcpu, &range, 1UL << (i % 12), &err);
+
+		if (ret == -1) {
+			if (err == EAGAIN) {
+				kvm_vm_free(vm);
+				continue;
+			}
+
+			TEST_ASSERT(err == EINTR,
+				    "Expected -EINTR, got ret=%d errno=%d", ret, err);
+			TEST_ASSERT_EQ(range.gpa, TEST_MEM_GPA);
+			TEST_ASSERT_EQ(range.size, TEST_MEM_SIZE);
+			got_eintr = true;
+
+			pre_fault(vcpu, TEST_MEM_GPA, TEST_MEM_SIZE);
+			vcpu_run(vcpu);
+			expect_ucall_done(vcpu);
+			kvm_vm_free(vm);
+			break;
+		}
+
+		TEST_ASSERT(!ret, "Expected 0 from KVM_PRE_FAULT_MEMORY, got ret=%d", ret);
+		TEST_ASSERT(range.size < TEST_MEM_SIZE, "Expected pre-fault progress");
+		kvm_vm_free(vm);
+	}
+
+	if (!got_eintr)
+		pr_info("Did not hit EL1 -EINTR window, skipping check\n");
+
+	if (kvm_check_cap(KVM_CAP_ARM_SVE)) {
+		int feature = KVM_ARM_VCPU_SVE;
+		bool got_sve_eintr = false;
+
+		pr_info("Testing pre-first-run KVM_PRE_FAULT_MEMORY -EINTR before SVE finalisation\n");
+		vm = setup_test_vm(false, true, guest_el1_touch_and_done, &vcpu);
+
+		/* Unfinalised SVE returns -EPERM, so -EINTR proves early signal check. */
+		for (i = 0; i < 512; i++) {
+			struct kvm_pre_fault_memory range = {
+				.gpa = TEST_MEM_GPA,
+				.size = page_size,
+			};
+
+			ret = pre_fault_with_sigalrm(vcpu, &range, 1UL << (i % 12), &err);
+			TEST_ASSERT(ret == -1 && (err == EINTR || err == EPERM),
+				    "Expected -EINTR or -EPERM, got ret=%d errno=%d",
+				    ret, err);
+			TEST_ASSERT_EQ(range.gpa, TEST_MEM_GPA);
+			TEST_ASSERT_EQ(range.size, page_size);
+			if (err == EINTR) {
+				got_sve_eintr = true;
+				break;
+			}
+		}
+
+		if (!got_sve_eintr)
+			pr_info("Did not hit SVE -EINTR window, skipping check\n");
+
+		vcpu_ioctl(vcpu, KVM_ARM_VCPU_FINALIZE, &feature);
+		pre_fault(vcpu, TEST_MEM_GPA, TEST_MEM_SIZE);
+		vcpu_run(vcpu);
+		expect_ucall_done(vcpu);
+		kvm_vm_free(vm);
+	}
+
+	TEST_ASSERT(!pthread_sigmask(SIG_SETMASK, &old_mask, NULL), "pthread_sigmask failed");
+	TEST_ASSERT(!sigaction(SIGALRM, &old_sa, NULL), "sigaction failed");
+}
+
+static struct kvm_vm *setup_32bit_vcpu(struct kvm_vcpu **vcpu_out)
+{
+	struct kvm_vcpu_init init;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+
+	vm = vm_create_barebones();
+	vm_ioctl(vm, KVM_ARM_PREFERRED_TARGET, &init);
+	init.features[0] |= BIT(KVM_ARM_VCPU_EL1_32BIT);
+
+	vcpu = __vm_vcpu_add(vm, 0);
+	vcpu_ioctl(vcpu, KVM_ARM_VCPU_INIT, &init);
+
+	*vcpu_out = vcpu;
+	return vm;
+}
+
+static void test_pre_first_run_set_events_32bit(void)
+{
+	const u64 orig_pc = 0x1000;
+	const u64 vbar = 0x2000;
+	struct kvm_vcpu_events events = { };
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+
+	pr_info("Testing pre-first-run KVM_SET_VCPU_EVENTS on 32-bit EL1 vCPU\n");
+
+	vm = setup_32bit_vcpu(&vcpu);
+	vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.pc), orig_pc);
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL1), vbar);
+
+	events.exception.ext_dabt_pending = 1;
+	vcpu_ioctl(vcpu, KVM_SET_VCPU_EVENTS, &events);
+
+	TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.pstate)) & PSR_AA32_MODE_MASK,
+		       PSR_AA32_MODE_ABT);
+	TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.pc)),
+		       vbar + AA32_DABT_VECT_OFFSET);
+	TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.regs[COMPAT_LR_ABT])),
+		       orig_pc + AA32_DABT_RET_OFFSET);
+	TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(spsr[KVM_SPSR_ABT])) & PSR_AA32_MODE_MASK,
+		       PSR_AA32_MODE_SVC);
+	TEST_ASSERT_EQ(vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ESR_EL1)),
+		       DFSR_FSC_EXTABT_NLPAE);
+
+	kvm_vm_free(vm);
+
+	/* Separate vCPU: all-zero events leave state intact and STD_BMAP writable. */
+	vm = setup_32bit_vcpu(&vcpu);
+	vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.pc), orig_pc);
+
+	memset(&events, 0, sizeof(events));
+	vcpu_ioctl(vcpu, KVM_SET_VCPU_EVENTS, &events);
+
+	TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.pstate)) & PSR_AA32_MODE_MASK,
+		       PSR_AA32_MODE_SVC);
+	TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.pc)), orig_pc);
+	TEST_ASSERT(vcpu_get_reg(vcpu, KVM_REG_ARM_STD_BMAP) != 0,
+		    "Expected non-zero KVM_REG_ARM_STD_BMAP");
+	vcpu_set_reg(vcpu, KVM_REG_ARM_STD_BMAP, 0);
+
+	kvm_vm_free(vm);
+}
+
 int main(void)
 {
 	bool has_prefault = kvm_check_cap(KVM_CAP_PRE_FAULT_MEMORY);
+	bool has_el1_32bit = kvm_check_cap(KVM_CAP_ARM_EL1_32BIT);
 	bool has_el2 = test_supports_el2();
 
-	TEST_REQUIRE(has_prefault || has_el2);
+	TEST_REQUIRE(has_prefault || has_el1_32bit || has_el2);
 
 	if (has_prefault) {
 		test_pre_first_run_el1();
+		test_pre_first_run_prefault_eintr();
 		test_thread_handoff(false);
 	} else {
 		pr_info("KVM_CAP_PRE_FAULT_MEMORY not supported, skipping pre-fault tests\n");
 	}
 
+	if (has_el1_32bit)
+		test_pre_first_run_set_events_32bit();
+	else
+		pr_info("AArch32 EL1 not supported, skipping 32-bit SEA test\n");
+
 	if (!has_el2) {
 		pr_info("EL2 not supported, skipping nested tests\n");
 		return 0;

base-commit: 7cf596e390fba9539a7473e2e2caaf35a1c1cfcc
-- 
2.34.1

