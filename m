Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653757;
	b=tobWQ1hGwF/Ja3kNm65r324hcCYd6MyYCnyRIhyPFbQKKLkqC0PYHy2eO80einLjezdp
	 C05g2N7W9oeWqXK4KzEwhkxkVmjDX6na4qpm/TtFC0+7O8VJNWWYE6JQMKWE1/NhcdUIH
	 vsjLa7UR1uIgb7wW43MSl1PZoy8QCm4hNxc+yoFu5RDYBxCwtN2d27uRIDWDd51aLmgL9
	 NiVrU9V8Rc2hxHxX1JvlErXr84alomFdQm79EukPbdqMc9C7CkODsBM3kCWgqhB8dPcY3
	 ELElYXbjHToNqriLd+bHjQqSWia6nbldmkmYBxpUIxoluC2zdCY2DVHXRIPh71Yo0sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653757;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U8ELMVbfMJ/3dUc3FJ1YhcSB7ZEAElyqOuZFCpAeGaU=;
	b=E5kXOEkjSkNomgmf+GuPz+zG8keQsJzs+FygawQWikyWCKtMiSgSMyQiS46DF0qkm+6U
	 8PH882eF2lQteyhgQKIVWvtHgSzLld8Za/6Ef21LJNVCY4h29tZwOK1q4eAvSXBNdlrJD
	 0arRnZP5Kt1WkrGv0gO62stqHItpFd/nG2sA9EeJjNMKfZ/r843md2iYfNabhgiIOBr8K
	 7uQONMA0sl0Rp8vJWsIaUBSbmyCrkD+1IqWkfFqf109yi5LaXEpCUZotzwbrKegeyZBnI
	 S1G0xYYxsMhYhINIxqyNpI7zU5mpgknnzNvypEAs+hKR9FuX5WrELOoSM8KliRHbtPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CHXic2rw;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B928606A333
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 14:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B928606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CHXic2rw
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C64AD1477;
	Mon,  7 Dec 2026 06:29:13 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 501373F7B4;
	Mon,  7 Dec 2026 06:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653756; bh=j58ZOVtNLFZf4912U8OFBtYqCZuR24n7QY1e7ZeoSV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CHXic2rwC1lX7D5yg8pkm+pM3bbuJLuZpUY259Av1/smsbLP6OP7IBO3jWuzvuwRb
	 G/umHy+OIEkzUHncBGJtPAF7FQJ49aAwUC4BmwQRPc5Uil5RMhpXhzYTrl6u+RxGog
	 C3tY4pjCYh8K76ndZZfQrc2+FD8UjOnxh9cK6EFk=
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
	linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before vcpu_load() in KVM_SET_VCPU_EVENTS
Date: Mon,  7 Dec 2026 14:28:49 +0000
Message-Id: <20261207142851.3709151-2-justin.he@arm.com>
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

KVM_SET_VCPU_EVENTS calls vcpu_load() before the first KVM_RUN, whereas
arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
nested vGIC state, timers and PMU on the first KVM_RUN in
kvm_arch_vcpu_run_pid_change().

Running vcpu_load() before then reads unsanitised guest sysregs and
touches uninitialised nested state. For instance, if userspace clears
ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated), sets
HCR_EL2.NV=1 at EL1 and calls KVM_SET_VCPU_EVENTS,
kvm_vcpu_load_hw_mmu() queues KVM_REQ_MAP_L1_VNCR_EL2. The first
KVM_RUN then dereferences a NULL vncr_tlb in kvm_map_l1_vncr() with
preemption disabled and kvm->mmu_lock held for read:

  [   73.636014] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000078
  [   73.801972] pc : kvm_map_l1_vncr+0x48/0x2d0
  [   73.884820] Call trace:
  [   73.887253]  kvm_map_l1_vncr+0x48/0x2d0 (P)
  [   73.891422]  check_nested_vcpu_requests+0xb8/0x168
  [   73.896200]  check_vcpu_requests+0x2a0/0x428
  [   73.900458]  kvm_arch_vcpu_ioctl_run+0x2d8/0x6d8
  [   73.905062]  kvm_vcpu_ioctl+0x388/0xaf0

In addition, for nested vCPUs, KVM_SET_VCPU_EVENTS evaluates exception
routing against unfinalised sysreg masks if called before the first run.

Extract the one-time initialisation from kvm_arch_vcpu_run_pid_change()
into kvm_vcpu_first_run_init(), tracked by a dedicated VCPU_HAS_RUN_ONCE
flag rather than vcpu->pid (which is only set by KVM_RUN). All existing
vcpu_has_run_once() users check whether this one-time initialisation has
completed rather than relying on vcpu->pid.

In __kvm_arm_vcpu_set_events(), return 0 early when no exception is
pending, validate the input before running the one-time init, and only
run kvm_vcpu_first_run_init() and vcpu_load()/vcpu_put() for NV vCPUs.
Non-NV event injection does not switch EL1/EL2 contexts or need loaded
hardware state; for protected VMs, running kvm_vcpu_first_run_init()
early would call pkvm_create_hyp_vcpu() and make pkvm_filter_vcpu_ioctl()
reject subsequent KVM_SET_ONE_REG/KVM_GET_ONE_REG/KVM_ARM_VCPU_INIT
calls with -EPERM.

Fixes: 5651590be08a ("KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS")
Cc: stable@vger.kernel.org
Signed-off-by: Jia He <justin.he@arm.com>
---
 Documentation/virt/kvm/api.rst    |  6 +++++
 arch/arm64/include/asm/kvm_host.h |  6 ++++-
 arch/arm64/kvm/arm.c              | 21 ++++++++-------
 arch/arm64/kvm/guest.c            | 43 +++++++++++++++++++++++--------
 4 files changed, 54 insertions(+), 22 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index e95c9cda085d..6cb904943722 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -1331,6 +1331,12 @@ See KVM_GET_VCPU_EVENTS for the data structure.
 Calling this ioctl on a vCPU that hasn't been initialized will return
 -ENOEXEC.
 
+For a nested virtualisation (EL2) vCPU, injecting a pending exception
+performs the one-time VM and vCPU initialisation normally done on the first
+KVM_RUN, so VM and vCPU configuration must be completed beforehand. It can
+return the same errors as the first KVM_RUN, including marking the VM dead
+(-EIO on subsequent ioctls) if vGIC resource mapping fails.
+
 4.33 KVM_GET_DEBUGREGS
 ----------------------
 
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index c75b0c623824..9e5a71718867 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1143,6 +1143,8 @@ struct kvm_vcpu_arch {
 #define VCPU_SVE_FINALIZED	__vcpu_single_flag(cflags, BIT(1))
 /* pKVM VCPU setup completed */
 #define VCPU_PKVM_FINALIZED	__vcpu_single_flag(cflags, BIT(2))
+/* First-run initialisation completed */
+#define VCPU_HAS_RUN_ONCE	__vcpu_single_flag(cflags, BIT(3))
 
 int kvm_arm_vcpu_finalize(struct kvm_vcpu *vcpu, int feature);
 bool kvm_arm_vcpu_is_finalized(struct kvm_vcpu *vcpu);
@@ -1361,7 +1363,9 @@ void kvm_arm_resume_guest(struct kvm *kvm);
 void kvm_pause_vcpu(struct kvm_vcpu *vcpu);
 void kvm_resume_vcpu(struct kvm_vcpu *vcpu);
 
-#define vcpu_has_run_once(vcpu)	(!!READ_ONCE((vcpu)->pid))
+#define vcpu_has_run_once(vcpu)	vcpu_get_flag(vcpu, VCPU_HAS_RUN_ONCE)
+
+int kvm_vcpu_first_run_init(struct kvm_vcpu *vcpu);
 
 int handle_exit(struct kvm_vcpu *vcpu, int exception_index);
 void handle_exit_early(struct kvm_vcpu *vcpu, int exception_index);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 21cd872ea394..1403ab447919 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1043,11 +1043,10 @@ static void kvm_init_mpidr_data(struct kvm *kvm)
 }
 
 /*
- * Handle both the initialisation that is being done when the vcpu is
- * run for the first time, as well as the updates that must be
- * performed each time we get a new thread dealing with this vcpu.
+ * Perform the one-time VM and vCPU initialisation required before the
+ * hardware vCPU state can be loaded.
  */
-int kvm_arch_vcpu_run_pid_change(struct kvm_vcpu *vcpu)
+int kvm_vcpu_first_run_init(struct kvm_vcpu *vcpu)
 {
 	struct kvm *kvm = vcpu->kvm;
 	int ret;
@@ -1122,11 +1121,17 @@ int kvm_arch_vcpu_run_pid_change(struct kvm_vcpu *vcpu)
 
 	mutex_lock(&kvm->arch.config_lock);
 	set_bit(KVM_ARCH_FLAG_HAS_RAN_ONCE, &kvm->arch.flags);
+	vcpu_set_flag(vcpu, VCPU_HAS_RUN_ONCE);
 	mutex_unlock(&kvm->arch.config_lock);
 
 	return ret;
 }
 
+int kvm_arch_vcpu_run_pid_change(struct kvm_vcpu *vcpu)
+{
+	return kvm_vcpu_first_run_init(vcpu);
+}
+
 bool kvm_arch_intc_initialized(struct kvm *kvm)
 {
 	return vgic_initialized(kvm);
@@ -2007,7 +2012,7 @@ static int kvm_arm_vcpu_get_events(struct kvm_vcpu *vcpu,
 static int kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 				   struct kvm_vcpu_events *events)
 {
-	int i, ret;
+	int i;
 
 	/* check whether the reserved field is zero */
 	for (i = 0; i < ARRAY_SIZE(events->reserved); i++)
@@ -2019,11 +2024,7 @@ static int kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 		if (events->exception.pad[i])
 			return -EINVAL;
 
-	vcpu_load(vcpu);
-	ret = __kvm_arm_vcpu_set_events(vcpu, events);
-	vcpu_put(vcpu);
-
-	return ret;
+	return __kvm_arm_vcpu_set_events(vcpu, events);
 }
 
 /*
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index b7d36c2abfdf..693e29b51bc1 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -790,8 +790,12 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 	bool has_esr = events->exception.serror_has_esr;
 	bool ext_dabt_pending = events->exception.ext_dabt_pending;
 	u64 esr = events->exception.serror_esr;
+	bool need_load = vcpu_has_nv(vcpu);
 	int ret = 0;
 
+	if (!ext_dabt_pending && !serror_pending)
+		return 0;
+
 	/*
 	 * EL2 injects an external abort only to complete a forwarded abort.
 	 * SError injection is forwarded.
@@ -799,6 +803,27 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 	if (vcpu_is_protected(vcpu) && ext_dabt_pending)
 		return -EPERM;
 
+	if (serror_pending) {
+		if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN) && has_esr)
+			return -EINVAL;
+
+		if (has_esr && (esr & ~ESR_ELx_ISS_MASK))
+			return -EINVAL;
+	}
+
+	/*
+	 * Nested exception injection switches between EL1 and EL2 contexts
+	 * via kvm_arch_vcpu_{put,load}() and evaluates routing against the
+	 * finalised sysreg masks.
+	 */
+	if (need_load) {
+		ret = kvm_vcpu_first_run_init(vcpu);
+		if (ret)
+			return ret;
+
+		vcpu_load(vcpu);
+	}
+
 	/*
 	 * Immediately commit the pending SEA to the vCPU's architectural
 	 * state which is necessary since we do not return a pending SEA
@@ -809,17 +834,8 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 		commit_pending_events(vcpu);
 	}
 
-	if (ret < 0)
-		return ret;
-
-	if (!serror_pending)
-		return 0;
-
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN) && has_esr)
-		return -EINVAL;
-
-	if (has_esr && (esr & ~ESR_ELx_ISS_MASK))
-		return -EINVAL;
+	if (ret < 0 || !serror_pending)
+		goto out;
 
 	if (has_esr)
 		ret = kvm_inject_serror_esr(vcpu, esr);
@@ -832,6 +848,11 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 	 * to inject more exceptions for some strange reason.
 	 */
 	commit_pending_events(vcpu);
+
+out:
+	if (need_load)
+		vcpu_put(vcpu);
+
 	return (ret < 0) ? ret : 0;
 }
 
-- 
2.34.1

