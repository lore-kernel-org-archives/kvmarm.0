Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653772;
	b=GPqNDhE/e6Kq+7xeDhttm1vXnMrlaaSqPI42g9FhYDz/E9COrMckNfdxk6zDCImx3dmG
	 6XwPjzQiUBn+UjQtCIyb2uga0kWWjVJwI/EQ6hFd8qRdVdP9Ds+YW6BVIULVZCnfcwLlr
	 zDHtqbjBrLBs0gBID2u4V9xRAA9SlCwA+c1RV+ei/8xIcZQ15T6I3J3DfExZwAcON06OL
	 FLnrFUbAolCPkeIP4lsI6mNU3RXTUXqvR3+6nvNQ4QrKG0HKjIdcvVfLjpCXU3K+lF65T
	 b7EiThbkmAmJaL7udtyVS7nhPZPpLheYeDPoMaHrmgU2c9nXSrLuUbr6wWvh6rbd02A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653772;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AbSCKDdXhfBXvjx52xOCX9G9M+uftqdws0tH70OEFZI=;
	b=rtcyZDvxaRYaRWSFQHc1oHQHBSsqJcjfpdaj82hiVLEFzbUggvWLqL+SbnENEkEaK4wi
	 CNrTA58D8rr7qDflZJCmjffzQP95brWOD2BrMHMw7Zp1NPLdnlFvvpYbv9TJOrT1zJ02L
	 GBsf4TG7sAufy8X9/cfdR/RjwuqH9FUTF9Fn7ctktLp/MPD6z/ZLUNGdtSdn+4Cq1x3TC
	 nk4XccfskNrXW2Mar6FzWuLorp3pLUXByXES48iEwkqbAPO/9EtTP8IN/MdCyylYuhQ/a
	 TDItRdbdrhusdh7i4RjZc/5Rs+HlIx7jAebOlAy81uteAS8a/PIFq5BWLo9Whp7Uujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FITLzslu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36F94606A31F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 14:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FITLzslu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EFED11477;
	Mon,  7 Dec 2026 06:29:28 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B9D6D3F7B4;
	Mon,  7 Dec 2026 06:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653771; bh=lXmHRjbgeWJ+TEpvKhT7n6ShDIIg21E1K9dyf0gQMtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FITLzslu+aIVSpMB6bvdRAy107rjven51W+3gkhrlCXFYOlZ9M/ozfbJcCCaEk4gi
	 x28Ix2XrHeo/ZtEcJHDNAnaWVStwv5AI9SszoA8UzCd8COeS3198lXAx0L3B1K3r+B
	 TQ+k/bMXOvtGD/pg/aMhB7xFdwHTx8gyoztsoV98=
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
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
Date: Mon,  7 Dec 2026 14:28:51 +0000
Message-Id: <20261207142851.3709151-4-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207142851.3709151-1-justin.he@arm.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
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

Extend nv_pre_fault_memory_test to exercise KVM_PRE_FAULT_MEMORY and
KVM_SET_VCPU_EVENTS before the first KVM_RUN.

Without EL2:
1. immediate_exit on the first KVM_RUN after pre-faulting.
2. Pre-faulting fails with -EPERM before SVE finalisation and succeeds
   after KVM_ARM_VCPU_FINALIZE.
3. Moving the vCPU between two threads around its first run.

With EL2:
1. ID_AA64MMFR4_EL1.NV_frac=0 with HCR_EL2.NV=1 at EL1h (verifies
   HCR_EL2.NV is masked RES0 during pre-faulting and no NULL vncr_tlb
   dereference occurs on the first KVM_RUN).
2. Pre-first-run KVM_SET_VCPU_EVENTS: all-zero events do not trigger
   early init, while SEA injection with NV_frac=0 and RAS hidden masks
   HCR_EL2.{NV,TEA} RES0, commits the SEA to EL1, and runs the EL1
   handler on the first KVM_RUN.
3. Thread handoff as above.

Signed-off-by: Jia He <justin.he@arm.com>
---
 .../kvm/arm64/nv_pre_fault_memory_test.c      | 416 ++++++++++++++++--
 1 file changed, 376 insertions(+), 40 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c b/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
index 09c1db303856..00a669897df7 100644
--- a/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
+++ b/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
@@ -1,15 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * nv_pre_fault_memory_test - Test KVM_PRE_FAULT_MEMORY on a vCPU whose
- * last-run context is nested.
- *
- * The guest enters vEL2, sets up its EL2 translation configuration into the
- * real EL1 registers then ERETs to vEL1 and exits to userspace so its vCPU
- * last-run context is nested backed by a shadow stage 2 MMU.
- *
- * Assert that pre-faulting ignores that and targets the canonical stage-2
- * page tables only.
+ * nv_pre_fault_memory_test - Test KVM_PRE_FAULT_MEMORY on arm64 before the
+ * first KVM_RUN, across vCPU thread changes, and, with nested virtualisation,
+ * from a live nested context.
  */
+#include <pthread.h>
+#include <sched.h>
+
+#include "kvm_syscalls.h"
 #include "kvm_util.h"
 #include "processor.h"
 #include "test_util.h"
@@ -22,18 +20,30 @@
 #define TEST_MEM_SIZE		SZ_2M
 #define TEST_MEM_GPA		SZ_1G
 
+static void guest_el1_touch_and_done(void)
+{
+	u64 offset;
+
+	GUEST_ASSERT_EQ(get_current_el(), 1);
+
+	for (offset = 0; offset < TEST_MEM_SIZE; offset += SZ_4K)
+		READ_ONCE(*(u64 *)(TEST_MEM_GPA + offset));
+
+	GUEST_DONE();
+}
+
 static void guest_el1_code(void)
 {
 	u64 offset;
 
 	GUEST_ASSERT_EQ(get_current_el(), 1);
 
-	/* Exit to userspace with the vEL1 (nested) context live. */
+	/* Exit to userspace (in vEL1 when running nested). */
 	GUEST_SYNC(1);
 
 	/*
-	 * Touch the prefaulted range. vstage-2 is disabled, so the shadow
-	 * stage-2 is a 1:1 view of the canonical IPA space.
+	 * Touch the prefaulted range. When nested, vstage-2 is disabled, so
+	 * the shadow stage-2 is a 1:1 view of the canonical IPA space.
 	 */
 	for (offset = 0; offset < TEST_MEM_SIZE; offset += SZ_4K)
 		READ_ONCE(*(u64 *)(TEST_MEM_GPA + offset));
@@ -97,22 +107,56 @@ static void pre_fault(struct kvm_vcpu *vcpu, u64 gpa, u64 size)
 	TEST_ASSERT_EQ(range.size, 0);
 }
 
-int main(void)
+static void expect_ucall_sync(struct kvm_vcpu *vcpu, u64 expected)
+{
+	struct ucall uc;
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_SYNC:
+		TEST_ASSERT_EQ(uc.args[1], expected);
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	default:
+		TEST_FAIL("Unhandled ucall: %ld", uc.cmd);
+	}
+}
+
+static void expect_ucall_done(struct kvm_vcpu *vcpu)
+{
+	struct ucall uc;
+
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	default:
+		TEST_FAIL("Unhandled ucall: %ld", uc.cmd);
+	}
+}
+
+static struct kvm_vm *setup_test_vm(bool has_el2, bool has_sve,
+				    void *guest_fn, struct kvm_vcpu **vcpu_out)
 {
 	struct kvm_vcpu_init init;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
-	struct ucall uc;
 	u64 npages;
 
-	TEST_REQUIRE(test_supports_el2());
-	TEST_REQUIRE(kvm_check_cap(KVM_CAP_PRE_FAULT_MEMORY));
-
 	vm = vm_create(1);
 
 	kvm_get_default_vcpu_target(vm, &init);
-	init.features[0] |= BIT(KVM_ARM_VCPU_HAS_EL2);
-	vcpu = aarch64_vcpu_add(vm, 0, &init, guest_code);
+	if (has_el2)
+		init.features[0] |= BIT(KVM_ARM_VCPU_HAS_EL2);
+	else
+		init.features[0] &= ~BIT(KVM_ARM_VCPU_HAS_EL2);
+	if (has_sve)
+		init.features[0] |= BIT(KVM_ARM_VCPU_SVE);
+
+	vcpu = aarch64_vcpu_add(vm, 0, &init, guest_fn);
 	kvm_arch_vm_finalize_vcpus(vm);
 
 	npages = TEST_MEM_SIZE / vm->page_size;
@@ -120,39 +164,331 @@ int main(void)
 				    TEST_MEM_SLOT, npages, 0);
 	virt_map(vm, TEST_MEM_GPA, TEST_MEM_GPA, npages);
 
+	*vcpu_out = vcpu;
+	return vm;
+}
+
+static void test_nested_post_run_pre_fault(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+
+	pr_info("Testing post-run pre-fault from nested vEL1 context\n");
+	vm = setup_test_vm(true, false, guest_code, &vcpu);
+
 	/* Run the guest until it has ERET'd from vEL2 to vEL1. */
 	vcpu_run(vcpu);
-	switch (get_ucall(vcpu, &uc)) {
-	case UCALL_SYNC:
-		TEST_ASSERT_EQ(uc.args[1], 1);
-		break;
-	case UCALL_ABORT:
-		REPORT_GUEST_ASSERT(uc);
-		break;
-	default:
-		TEST_FAIL("Unhandled ucall: %ld", uc.cmd);
-	}
+	expect_ucall_sync(vcpu, 1);
 
 	/*
 	 * The vCPU's last-run context is vEL1, so its hw_mmu is a shadow
-	 * stage-2 MMU.
-	 *
-	 * Pre-faulting must ignore that and populate the canonical stage-2.
+	 * stage-2 MMU. Pre-faulting must ignore that and populate the
+	 * canonical stage-2.
 	 */
 	pre_fault(vcpu, TEST_MEM_GPA, TEST_MEM_SIZE);
 
 	/* Resume at vEL1 and touch the prefaulted range. */
 	vcpu_run(vcpu);
-	switch (get_ucall(vcpu, &uc)) {
-	case UCALL_DONE:
-		break;
-	case UCALL_ABORT:
-		REPORT_GUEST_ASSERT(uc);
-		break;
-	default:
-		TEST_FAIL("Unhandled ucall: %ld", uc.cmd);
+	expect_ucall_done(vcpu);
+
+	kvm_vm_free(vm);
+}
+
+/* Copy the EL2 S1 configuration into the EL1 sysregs for vEL1. */
+static void copy_el2_sysregs_to_el1(struct kvm_vcpu *vcpu)
+{
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_SCTLR_EL1),
+		     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_SCTLR_EL2)));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL1),
+		     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TCR_EL2)));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TTBR0_EL1),
+		     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_TTBR0_EL2)));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_MAIR_EL1),
+		     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_MAIR_EL2)));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_CPACR_EL1), 3ULL << 20);
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL1),
+		     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL2)));
+	vcpu_set_reg(vcpu, ARM64_CORE_REG(sp_el1),
+		     vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_SP_EL2)));
+}
+
+/*
+ * Pre-fault before the first KVM_RUN with ID_AA64MMFR4_EL1.NV_frac == 0
+ * (no vncr_tlb) and HCR_EL2.NV=1 at EL1h. Early vCPU initialisation during
+ * pre-faulting finalises sysreg_masks (masking HCR_EL2.NV RES0) before
+ * vcpu_load(), avoiding the NULL vncr_tlb dereference on the first KVM_RUN.
+ */
+static void test_pre_first_run_no_nv2(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	u64 val;
+
+	pr_info("Testing pre-first-run pre-fault with NV_frac=0 and HCR_EL2.NV=1\n");
+	vm = setup_test_vm(true, false, guest_el1_touch_and_done, &vcpu);
+
+	copy_el2_sysregs_to_el1(vcpu);
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64MMFR4_EL1));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64MMFR4_EL1),
+		     val & ~ID_AA64MMFR4_EL1_NV_frac);
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2),
+		     (val & ~HCR_EL2_TGE) | HCR_EL2_NV | HCR_EL2_RW);
+	vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.pstate),
+		     PSR_MODE_EL1h | PSR_F_BIT | PSR_I_BIT | PSR_A_BIT | PSR_D_BIT);
+
+	pre_fault(vcpu, TEST_MEM_GPA, TEST_MEM_SIZE);
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2));
+	TEST_ASSERT(!(val & HCR_EL2_NV),
+		    "Expected HCR_EL2.NV to be masked RES0 after pre-fault, got 0x%lx",
+		    val);
+
+	vcpu_run(vcpu);
+	expect_ucall_done(vcpu);
+
+	kvm_vm_free(vm);
+}
+
+struct handoff_args {
+	struct kvm_vcpu *vcpu;
+	int cpu;
+};
+
+static void *first_run_worker(void *arg)
+{
+	struct handoff_args *h = arg;
+
+	if (h->cpu >= 0)
+		pin_self_to_cpu(h->cpu);
+	pre_fault(h->vcpu, TEST_MEM_GPA + SZ_1M, TEST_MEM_SIZE - SZ_1M);
+
+	vcpu_run(h->vcpu);
+	expect_ucall_sync(h->vcpu, 1);
+	return NULL;
+}
+
+/*
+ * Pre-fault in the main thread, then pre-fault and run the vCPU for the
+ * first time in a worker thread, then pre-fault and run it again in the
+ * main thread. vcpu->pid changes on both KVM_RUN calls: from NULL to the
+ * worker, then from the worker to the main thread. If at least two CPUs
+ * are available, the two threads are pinned to different CPUs.
+ */
+static void test_thread_handoff(bool has_el2)
+{
+	struct handoff_args h = { .cpu = -1 };
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	cpu_set_t allowed;
+	int cpu, cpu0 = -1;
+	pthread_t thr;
+
+	pr_info("Testing pre-fault across a thread handoff (%s vCPU)\n",
+		has_el2 ? "EL2" : "EL1");
+
+	CPU_ZERO(&allowed);
+	kvm_pthread_getaffinity(pthread_self(), &allowed);
+	for (cpu = 0; cpu < CPU_SETSIZE; cpu++) {
+		if (!CPU_ISSET(cpu, &allowed))
+			continue;
+		if (cpu0 < 0) {
+			cpu0 = cpu;
+		} else {
+			h.cpu = cpu;
+			break;
+		}
+	}
+	if (h.cpu < 0)
+		pr_info("Only one CPU available, not testing CPU migration\n");
+
+	if (cpu0 >= 0)
+		pin_self_to_cpu(cpu0);
+	vm = setup_test_vm(has_el2, false,
+			   has_el2 ? guest_code : guest_el1_code, &vcpu);
+	pre_fault(vcpu, TEST_MEM_GPA, SZ_1M);
+
+	h.vcpu = vcpu;
+	kvm_pthread_create(&thr, NULL, first_run_worker, &h);
+	kvm_pthread_join(thr, NULL);
+
+	pre_fault(vcpu, TEST_MEM_GPA, TEST_MEM_SIZE);
+	vcpu_run(vcpu);
+	expect_ucall_done(vcpu);
+
+	kvm_pthread_setaffinity(pthread_self(), &allowed);
+
+	kvm_vm_free(vm);
+}
+
+static void test_pre_first_run_el1(void)
+{
+	int feature = KVM_ARM_VCPU_SVE;
+	size_t page_size = getpagesize();
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	int ret;
+
+	pr_info("Testing pre-fault, then immediate_exit on the first KVM_RUN\n");
+	vm = setup_test_vm(false, false, guest_el1_touch_and_done, &vcpu);
+	pre_fault(vcpu, TEST_MEM_GPA, page_size);
+
+	vcpu->run->immediate_exit = 1;
+	ret = __vcpu_run(vcpu);
+	TEST_ASSERT(ret == -1 && errno == EINTR,
+		    "Expected -EINTR on immediate_exit, got ret=%d errno=%d",
+		    ret, errno);
+	vcpu->run->immediate_exit = 0;
+
+	pre_fault(vcpu, TEST_MEM_GPA, TEST_MEM_SIZE);
+	vcpu_run(vcpu);
+	expect_ucall_done(vcpu);
+	kvm_vm_free(vm);
+
+	if (!kvm_check_cap(KVM_CAP_ARM_SVE)) {
+		pr_info("SVE not supported, skipping SVE finalisation test\n");
+		return;
+	}
+
+	pr_info("Testing pre-fault before and after SVE finalisation\n");
+	vm = setup_test_vm(false, true, guest_el1_touch_and_done, &vcpu);
+	{
+		struct kvm_pre_fault_memory range = {
+			.gpa = TEST_MEM_GPA,
+			.size = page_size,
+		};
+
+		ret = __vcpu_ioctl(vcpu, KVM_PRE_FAULT_MEMORY, &range);
+		TEST_ASSERT(ret == -1 && errno == EPERM,
+			    "Expected -EPERM before SVE finalisation, got ret=%d errno=%d",
+			    ret, errno);
 	}
 
+	vcpu_ioctl(vcpu, KVM_ARM_VCPU_FINALIZE, &feature);
+	pre_fault(vcpu, TEST_MEM_GPA, page_size);
+	pre_fault(vcpu, TEST_MEM_GPA + page_size, page_size);
+	vcpu_run(vcpu);
+	expect_ucall_done(vcpu);
+	kvm_vm_free(vm);
+}
+
+static void sea_el1_handler(struct ex_regs *regs)
+{
+	u64 esr = read_sysreg(esr_el1);
+
+	GUEST_ASSERT_EQ(get_current_el(), 1);
+	GUEST_ASSERT_EQ(ESR_ELx_EC(esr), ESR_ELx_EC_DABT_CUR);
+	GUEST_ASSERT_EQ(esr & ESR_ELx_FSC, ESR_ELx_FSC_EXTABT);
+	GUEST_SYNC(2);
+}
+
+/*
+ * Verify pre-first-run KVM_SET_VCPU_EVENTS on an EL2 vCPU: all-zero events
+ * are a no-op, while SEA injection runs early init so that raw HCR_EL2.NV
+ * (with NV_frac=0) and HCR_EL2.TEA (with RAS hidden) are masked RES0 before
+ * routing.
+ */
+static void test_pre_first_run_set_events(void)
+{
+	struct kvm_vcpu_events events = { };
+	u64 vbar_el1, esr_el2_before, val;
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+
+	pr_info("Testing pre-first-run KVM_SET_VCPU_EVENTS on EL2 vCPU\n");
+	vm = setup_test_vm(true, false, guest_el1_touch_and_done, &vcpu);
+
+	vm_init_descriptor_tables(vm);
+	vcpu_init_descriptor_tables(vcpu);
+	vm_install_sync_handler(vm, VECTOR_SYNC_CURRENT, ESR_ELx_EC_DABT_CUR,
+				sea_el1_handler);
+
+	copy_el2_sysregs_to_el1(vcpu);
+	vbar_el1 = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_VBAR_EL1));
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64MMFR4_EL1));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64MMFR4_EL1),
+		     val & ~ID_AA64MMFR4_EL1_NV_frac);
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2),
+		     (val & ~HCR_EL2_TGE) | HCR_EL2_NV | HCR_EL2_RW);
+	vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.pstate),
+		     PSR_MODE_EL1h | PSR_F_BIT | PSR_I_BIT | PSR_A_BIT | PSR_D_BIT);
+
+	/* All-zero events must not trigger early init or finalise sysreg masks. */
+	vcpu_ioctl(vcpu, KVM_SET_VCPU_EVENTS, &events);
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2));
+	TEST_ASSERT(val & HCR_EL2_NV,
+		    "All-zero KVM_SET_VCPU_EVENTS should not finalise sysreg masks");
+
+	/* Hide RAS and set raw HCR_EL2.TEA=1; early init must mask TEA RES0. */
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64PFR0_EL1));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ID_AA64PFR0_EL1),
+		     val & ~ID_AA64PFR0_EL1_RAS);
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2));
+	vcpu_set_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2), val | HCR_EL2_TEA);
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2));
+	TEST_ASSERT(val & HCR_EL2_TEA,
+		    "Expected raw HCR_EL2.TEA=1 before KVM_SET_VCPU_EVENTS, got 0x%lx",
+		    val);
+
+	esr_el2_before = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ESR_EL2));
+
+	events.exception.ext_dabt_pending = 1;
+	vcpu_ioctl(vcpu, KVM_SET_VCPU_EVENTS, &events);
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_HCR_EL2));
+	TEST_ASSERT(!(val & (HCR_EL2_NV | HCR_EL2_TEA)),
+		    "Expected HCR_EL2.{NV,TEA} to be masked RES0, got 0x%lx", val);
+
+	val = vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.pstate));
+	TEST_ASSERT_EQ(val & PSR_MODE_MASK, PSR_MODE_EL1h);
+
+	val = vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.pc));
+	TEST_ASSERT_EQ(val, vbar_el1 + 0x200);
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ESR_EL1));
+	TEST_ASSERT_EQ(ESR_ELx_EC(val), ESR_ELx_EC_DABT_CUR);
+	TEST_ASSERT_EQ(val & ESR_ELx_FSC, ESR_ELx_FSC_EXTABT);
+
+	val = vcpu_get_reg(vcpu, KVM_ARM64_SYS_REG(SYS_ESR_EL2));
+	TEST_ASSERT_EQ(val, esr_el2_before);
+
+	/* Verify the first KVM_RUN executes the EL1 SEA handler without oops. */
+	vcpu_run(vcpu);
+	expect_ucall_sync(vcpu, 2);
+
 	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	bool has_prefault = kvm_check_cap(KVM_CAP_PRE_FAULT_MEMORY);
+	bool has_el2 = test_supports_el2();
+
+	TEST_REQUIRE(has_prefault || has_el2);
+
+	if (has_prefault) {
+		test_pre_first_run_el1();
+		test_thread_handoff(false);
+	} else {
+		pr_info("KVM_CAP_PRE_FAULT_MEMORY not supported, skipping pre-fault tests\n");
+	}
+
+	if (!has_el2) {
+		pr_info("EL2 not supported, skipping nested tests\n");
+		return 0;
+	}
+
+	test_pre_first_run_set_events();
+	if (has_prefault) {
+		test_nested_post_run_pre_fault();
+		test_pre_first_run_no_nv2();
+		test_thread_handoff(true);
+	}
+
 	return 0;
 }
-- 
2.34.1

