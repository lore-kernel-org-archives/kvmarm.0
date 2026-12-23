Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996753;
	b=YSiVmxwJlHwS3G0RULAAuixhwwAgUmeE1axdWS8LIf4wN/KrRefWH5QlWchlg6pcMEAm
	 kf0XP2KbfYw+GWjVA4XfTKKaR1wevrU3uTFQM29HP5TWqAy0DU705Mt1m6LM/bA4o5Fa9
	 IzZLjc/7FIRrWq92nfL35Cz9GSO/I2X+D0UU2+Re9NdIH/6dZDHhrKgakhaxhyWMU8IIf
	 HfTP6QHFopBXoJiGZX/33GHd3URnWaBNyZssyNHIyj8a44AX8Uu8dE0ayraC2/Uk5nMgg
	 x8JsszjNSLf7rcf1uI56DEUyb0FVPU7v28SK+m69rCI8oT6VgCKZS7utNmB9Zoyg+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996753;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=elq5nU/QiQmVz+dOuKhTLRuSiSWJrwKR0WY9mSLXr78=;
	b=q249dTI85wJ5pUjyxK4QrhO/tqLt4a+4jN03TeKmjN7LBwCRJeg6370okRBpJu1afema
	 VV4gpmVTbEpgzewN1xFpduxXCYcIMu0KjiyZ5No5aGJDqOeRgX2wO5JHHB8H7EUAZPGyL
	 N3OmaITZs/73VOiQEEL+y/tE4ZLu5NX5XT8Of52hr4ya9DWQFrqFEDbgwch7tZFQk8/vY
	 W1OVqTwyq1EHx6shm3XQ1KoIDOMFOHqGWnNUAWPF+3lPIT88k0rOHrRa2EUYFTuWsAvQy
	 HHeCrUoY++s/BFqYRaO4yAtV/DF/UCjGRenjQnvETRdHJYycfwFYhyCOD4cM1G12aAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vfXQSQKg;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5107F606B6A8
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5107F606B6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vfXQSQKg
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=elq5nU/QiQmVz+dOuKhTLRuSiSWJrwKR0WY9mSLXr78=;
	b=vfXQSQKg2E2+Ghcryh5rs+/v9RhPJRtZigi9opq1FwVsc1pLcstapXcoFhgk/2eapii4XtJk8
	8iFteXFcDp8IDASkE+1VUGItlsWwJHuoyIfMxtCtb10aDt9DCjxY8paeLLOQe0f6UFaE6FeiviS
	9hOcMmqYJQ6FXmpT0XAAFPY=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZk3bvwznTV6;
	Wed, 23 Dec 2026 11:30:54 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 52A6C4057C;
	Wed, 23 Dec 2026 11:32:30 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:28 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 67/86] KVM: arm64: pvm: Enable PVM on compatible EL1 hosts
Date: Wed, 23 Dec 2026 11:29:15 +0800
Message-ID: <20261223032939.2588-68-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

Without EL2, KVM would ignore kvm-arm.mode=pvm and fail to initialize.
Handle the request before the EL2 checks, rejecting it unless the kernel
was built with the PVM layout. If EL2 is available, run ordinary KVM.

CPU capabilities are enabled before KVM initializes the PVM static
key. Check the boot mode when selecting the Spectre-v2 vector slot on
CPUs that need the firmware workaround.

The shadow TTBR1 root includes host mappings. Require hierarchical
permissions to prevent guest access to these mappings. Require
FEAT_E0PD to prevent guest EL0 from accessing the guest kernel address
space. This does not provide full privilege isolation within a guest.

Indirect permissions and permission overlays disable hierarchical
permissions (Arm ARM, R_JHSVW and R_BVXDG). PVM uses direct permissions
and leaves TCR2_EL1 unchanged. Trapping POR_EL0 alone would still let
the host's overlays restrict guest accesses. Reject hosts implementing
FEAT_S1PIE or FEAT_S1POE even when these features are disabled.

Enable the static key after the host checks and software timer
initialization. Use VM_PVM for new VMs. Guest entry does not
require a physically contiguous struct kvm, so allow kvzalloc() to
fall back to vmalloc().

An outer hypervisor may report no 4 KiB stage-2 support. PVM uses 4
KiB stage-1 mappings, so skip the stage-2 granule check and VMID
allocation but retain the IPA limit calculation.

Document how to configure an EL1 host and boot an L2 guest.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 .../admin-guide/kernel-parameters.txt         |  9 ++
 Documentation/virt/kvm/arm/index.rst          |  1 +
 Documentation/virt/kvm/arm/pvm.rst            | 59 ++++++++++++
 arch/arm64/include/asm/kvm_host.h             |  1 +
 arch/arm64/include/asm/kvm_pvm.h              |  4 +
 arch/arm64/kernel/proton-pack.c               |  7 +-
 arch/arm64/kvm/Kconfig                        | 14 ++-
 arch/arm64/kvm/arm.c                          | 55 +++++++++---
 arch/arm64/kvm/pvm/pvm.c                      | 90 +++++++++++++++++++
 arch/arm64/kvm/reset.c                        |  5 ++
 10 files changed, 224 insertions(+), 21 deletions(-)
 create mode 100644 Documentation/virt/kvm/arm/pvm.rst

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..0ac0b4685118 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3274,6 +3274,15 @@ Kernel parameters
 				virtualization. Requires at least ARMv8.4
 				hardware (with FEAT_NV2).
 
+			pvm: software hypervisor mode that does not rely on EL2.
+			     Requires CONFIG_KVM_PVM on a 4 KiB, VA48 EL1 host.
+			     Supported Linux guests use 4 KiB pages and a
+			     39-bit TTBR1 region. A 48-bit TTBR0 identity map
+			     can be used for early boot within the low 47 bits
+			     covered by the user shadow tables.
+			     If the host enables TCR_EL1.TBI1, the guest must
+			     also enable TBI1 when it enables its MMU.
+
 			Defaults to VHE/nVHE based on hardware support. Setting
 			mode to "protected" will disable kexec and hibernation
 			for the host. To force nVHE on VHE hardware, add
diff --git a/Documentation/virt/kvm/arm/index.rst b/Documentation/virt/kvm/arm/index.rst
index 0856b4942e05..43c6fe971608 100644
--- a/Documentation/virt/kvm/arm/index.rst
+++ b/Documentation/virt/kvm/arm/index.rst
@@ -11,6 +11,7 @@ ARM
    hyp-abi
    hypercalls
    pkvm
+   pvm
    pvtime
    ptp_kvm
    vcpu-features
diff --git a/Documentation/virt/kvm/arm/pvm.rst b/Documentation/virt/kvm/arm/pvm.rst
new file mode 100644
index 000000000000..806c94281521
--- /dev/null
+++ b/Documentation/virt/kvm/arm/pvm.rst
@@ -0,0 +1,59 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+==================================
+Running an arm64 guest without EL2
+==================================
+
+PVM lets KVM run an AArch64 guest when the host kernel runs at EL1
+and has no usable EL2. For example, an outer hypervisor can run a Linux
+VM without exposing virtual EL2. That VM can then use PVM to run a
+second Linux guest. This mode is distinct from protected KVM (pKVM).
+
+Execution model
+===============
+
+Both the guest kernel and guest userspace execute at physical EL0.
+KVM tracks the guest exception level in software. It handles privileged
+instructions and exceptions at EL1 and projects the guest state back
+onto EL0 on return. The guest uses a software GICv3 CPU interface and
+one timer per vCPU.
+
+KVM walks guest page tables in software and installs 4 KiB stage-1
+shadow mappings. The shadow tables combine permissions needed by guest
+EL0 and EL1. A guest kernel cannot rely on the usual hardware privilege
+boundary between itself and its userspace. Use this mode only with
+workloads that can tolerate this limitation.
+
+Host and guest requirements
+===========================
+
+Build the host with CONFIG_KVM_PVM, 4 KiB pages and 48-bit virtual
+addresses. Boot it with kvm-arm.mode=pvm. If EL2 is available, KVM
+uses its ordinary hardware backend instead. The virtual address
+reservation described in Documentation/arch/arm64/memory.rst applies
+even when the boot parameter is absent.
+
+The host needs FEAT_E0PD and hierarchical permissions for TTBR1.
+PVM does not support hosts with FEAT_S1PIE or FEAT_S1POE.
+Hardware stage-2 translation is not required.
+
+Use a little-endian AArch64 Linux guest with 4 KiB pages, a 39-bit
+kernel virtual address space and the EL1h kernel stack. If the host
+enables TCR_EL1.TBI1, the guest must enable it when turning on its MMU.
+The guest need not use the same kernel configuration as the host.
+
+Userspace considerations
+========================
+
+* Create an in-kernel GICv3 before running the vCPUs. Probe the virtual
+  timer IRQ attribute and save only the virtual timer state as described
+  in Documentation/virt/kvm/devices/vcpu.rst.
+* For a 48-bit IPA space, keep memory slots below the reserved upper
+  512 GiB. PVM does not support guest_memfd. Pause all
+  guest memory writers for dirty bitmap snapshots. See
+  Documentation/virt/kvm/api.rst for the address and logging constraints.
+* When a data abort lacks a valid syndrome, KVM can recover the transfer
+  for single integer LDR and STR instructions with an unsigned immediate
+  or an X-register offset. Other forms can require userspace emulation.
+  Enable KVM_CAP_ARM_NISV_TO_USER to receive KVM_EXIT_ARM_NISV for these
+  accesses. Otherwise KVM_RUN can return -ENOSYS.
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index b90c4717d846..a2a0906f8caf 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -120,6 +120,7 @@ enum kvm_mode {
 	KVM_MODE_DEFAULT,
 	KVM_MODE_PROTECTED,
 	KVM_MODE_NV,
+	KVM_MODE_PVM,
 	KVM_MODE_NONE,
 };
 #ifdef CONFIG_KVM
diff --git a/arch/arm64/include/asm/kvm_pvm.h b/arch/arm64/include/asm/kvm_pvm.h
index ab1c45603bed..04ffa6bf1b39 100644
--- a/arch/arm64/include/asm/kvm_pvm.h
+++ b/arch/arm64/include/asm/kvm_pvm.h
@@ -16,6 +16,8 @@ u64 kvm_rv_timer_get_reg(struct kvm_vcpu *vcpu, u64 regid);
 bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 			       bool is_write, u64 *val);
 
+void __init kvm_arm_init_pvm(void);
+
 #define PVM_SHADOW_S1_VA_BITS 48
 #define PVM_GUEST_S1_MAX_VA_BITS 48
 #define PVM_SHADOW_S1_USER_MAX_VA_BITS 47
@@ -27,6 +29,8 @@ bool kvm_pvm_vgic_cpuif_access(struct kvm_vcpu *vcpu, u32 sysreg,
 #define PVM_SHADOW_S1_KERNEL_BASE \
 	(BIT_ULL(PVM_SHADOW_S1_VA_BITS) - BIT_ULL(PVM_GKERNEL_VA_BITS))
 
+void kvm_arm_destroy_pvm(void);
+
 bool kvm_pvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu);
 void kvm_pvm_vgic_flush_hwstate(struct kvm_vcpu *vcpu);
 
diff --git a/arch/arm64/kernel/proton-pack.c b/arch/arm64/kernel/proton-pack.c
index 3bcf86154d95..ef2231f4eb4e 100644
--- a/arch/arm64/kernel/proton-pack.c
+++ b/arch/arm64/kernel/proton-pack.c
@@ -28,6 +28,7 @@
 
 #include <asm/debug-monitors.h>
 #include <asm/insn.h>
+#include <asm/kvm_host.h>
 #include <asm/spectre.h>
 #include <asm/traps.h>
 #include <asm/vectors.h>
@@ -220,10 +221,10 @@ static void install_bp_hardening_cb(bp_hardening_cb_t fn)
 	__this_cpu_write(bp_hardening_data.fn, fn);
 
 	/*
-	 * Vinz Clortho takes the hyp_vecs start/end "keys" at
-	 * the door when we're a guest. Skip the hyp-vectors work.
+	 * CPU capabilities are enabled before KVM initializes the PVM
+	 * static key. Use the boot mode to select the EL1 vector slot.
 	 */
-	if (!is_hyp_mode_available())
+	if (!is_hyp_mode_available() && kvm_get_mode() != KVM_MODE_PVM)
 		return;
 
 	__this_cpu_write(bp_hardening_data.slot, HYP_VECTOR_SPECTRE_DIRECT);
diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index 03f671b9e6d1..499995029f20 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -45,11 +45,17 @@ config KVM_PVM
 	bool "Software virtualization without EL2"
 	depends on ARM64_4K_PAGES && ARM64_VA_BITS_48
 	help
-	  Allow KVM to run guests on an EL1 host without usable EL2.
-	  Reserve the highest 512 GiB of kernel virtual address space for
-	  guest kernel mappings.
+	  Allow KVM to run guests on an EL1 host without usable EL2. PVM
+	  executes guests at physical EL0 and uses shadow stage-1 page
+	  tables, a software GICv3 CPU interface and software timers.
 
-	  Say N if unsure.
+	  This reserves the highest 512 GiB of kernel virtual address space
+	  for guest kernel mappings and moves vmemmap, PCI I/O and fixmap
+	  below that window. Enable the mode with kvm-arm.mode=pvm. Hosts
+	  also need FEAT_E0PD.
+
+	  PVM does not provide complete privilege isolation between the
+	  userspace and kernel of one guest. Say N if unsure.
 
 config PTDUMP_STAGE2_DEBUGFS
 	bool "Present the stage-2 pagetables to debugfs"
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 4a99546f5dcb..a33218d29e08 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -44,6 +44,7 @@
 #include <asm/kvm_ptrauth.h>
 #include <asm/sections.h>
 #include <asm/stacktrace/nvhe.h>
+#include <asm/kvm_pvm.h>
 
 #include <kvm/arm_hypercalls.h>
 #include <kvm/arm_pmu.h>
@@ -243,6 +244,8 @@ static int kvm_init_vm_flavor(struct kvm *kvm, unsigned long type)
 			kvm->arch.vm_flavor = VM_PKVM;
 	} else if (protected) {
 		return -EINVAL;
+	} else if (is_pvm_mode()) {
+		kvm->arch.vm_flavor = VM_PVM;
 	} else if (has_vhe()) {
 		kvm->arch.vm_flavor = VM_VHE;
 	} else {
@@ -577,7 +580,7 @@ struct kvm *kvm_arch_alloc_vm(void)
 {
 	size_t sz = sizeof(struct kvm);
 
-	if (!has_vhe())
+	if (!has_vhe() && !is_pvm_mode())
 		return kzalloc(sz, GFP_KERNEL_ACCOUNT);
 
 	return kvzalloc(sz, GFP_KERNEL_ACCOUNT);
@@ -3352,7 +3355,13 @@ static __init int kvm_arm_init(void)
 	int err;
 	bool in_hyp_mode;
 
-	if (!is_hyp_mode_available()) {
+	if (kvm_get_mode() == KVM_MODE_PVM) {
+		kvm_arm_init_pvm();
+		if (is_hyp_mode_available())
+			kvm_mode = KVM_MODE_DEFAULT;
+	}
+
+	if (!is_hyp_mode_available() && !is_pvm_mode()) {
 		kvm_info("HYP mode not available\n");
 		return -ENODEV;
 	}
@@ -3365,7 +3374,7 @@ static __init int kvm_arm_init(void)
 	err = kvm_sys_reg_table_init();
 	if (err) {
 		kvm_info("Error initializing system register tables");
-		return err;
+		goto out_pvm;
 	}
 
 	in_hyp_mode = is_kernel_in_hyp_mode();
@@ -3377,19 +3386,21 @@ static __init int kvm_arm_init(void)
 
 	err = kvm_set_ipa_limit();
 	if (err)
-		return err;
+		goto out_pvm;
 
 	err = kvm_arm_init_sve();
 	if (err)
-		return err;
+		goto out_pvm;
 
-	err = kvm_arm_vmid_alloc_init();
-	if (err) {
-		kvm_err("Failed to initialize VMID allocator.\n");
-		return err;
+	if (!is_pvm_mode()) {
+		err = kvm_arm_vmid_alloc_init();
+		if (err) {
+			kvm_err("Failed to initialize VMID allocator.\n");
+			goto out_pvm;
+		}
 	}
 
-	if (!in_hyp_mode) {
+	if (!in_hyp_mode && !is_pvm_mode()) {
 		err = init_hyp_mode();
 		if (err)
 			goto out_err;
@@ -3405,7 +3416,8 @@ static __init int kvm_arm_init(void)
 	if (err)
 		goto out_hyp;
 
-	kvm_info("%s%sVHE%s mode initialized successfully\n",
+	if (!is_pvm_mode())
+		kvm_info("%s%sVHE%s mode initialized successfully\n",
 		 in_hyp_mode ? "" : (is_protected_kvm_enabled() ?
 				     "Protected " : "Hyp "),
 		 in_hyp_mode ? "" : (cpus_have_final_cap(ARM64_KVM_HVHE) ?
@@ -3424,20 +3436,26 @@ static __init int kvm_arm_init(void)
 	 * This should be called after initialization is done and failure isn't
 	 * possible anymore.
 	 */
-	if (!in_hyp_mode)
+	if (!in_hyp_mode && !is_pvm_mode())
 		finalize_init_hyp_mode();
 
 	kvm_arm_initialised = true;
+	if (is_pvm_mode())
+		kvm_info("PVM mode initialized successfully\n");
 
 	return 0;
 
 out_subs:
 	teardown_subsystems();
 out_hyp:
-	if (!in_hyp_mode)
+	if (!in_hyp_mode && !is_pvm_mode())
 		teardown_hyp_mode();
 out_err:
-	kvm_arm_vmid_alloc_free();
+	if (!is_pvm_mode())
+		kvm_arm_vmid_alloc_free();
+out_pvm:
+	if (is_pvm_mode())
+		kvm_arm_destroy_pvm();
 	return err;
 }
 
@@ -3451,6 +3469,15 @@ static int __init early_kvm_mode_cfg(char *arg)
 		return 0;
 	}
 
+	if (strcmp(arg, "pvm") == 0) {
+		if (!kvm_pvm_is_configured()) {
+			pr_warn_once("PVM support is not enabled in this kernel\n");
+			return -EINVAL;
+		}
+		kvm_mode = KVM_MODE_PVM;
+		return 0;
+	}
+
 	if (!is_hyp_mode_available()) {
 		pr_warn_once("KVM is not available. Ignoring kvm-arm.mode\n");
 		return 0;
diff --git a/arch/arm64/kvm/pvm/pvm.c b/arch/arm64/kvm/pvm/pvm.c
index dd505a2d8381..b89b4d14f224 100644
--- a/arch/arm64/kvm/pvm/pvm.c
+++ b/arch/arm64/kvm/pvm/pvm.c
@@ -6,8 +6,98 @@
 
 #include <linux/kvm_host.h>
 
+#include <asm/cpufeature.h>
+#include <asm/kvm_pvm.h>
+#include <asm/memory.h>
+#include <asm/pgtable-hwdef.h>
+#include <asm/sysreg.h>
 #include <asm/virt.h>
 
+#include "rv_timer.h"
+
 #ifdef CONFIG_KVM_PVM
 DEFINE_STATIC_KEY_FALSE(kvm_pvm_is_available);
 #endif
+
+void __init kvm_arm_init_pvm(void)
+{
+	u64 mmfr2, mmfr3;
+	int ret;
+
+	/*
+	 * PVM requires the L1 kernel to run at EL1, so it only supports
+	 * hosts without a usable EL2: with EL2 available the host kernel
+	 * either runs at EL2 itself (VHE) or leaves EL2 to a hypervisor
+	 * (nVHE), and neither matches the EL1-based shadow entry path.
+	 */
+	if (is_hyp_mode_available()) {
+		kvm_err("PVM: not supported when EL2 is available\n");
+		return;
+	}
+	if (PAGE_SHIFT != 12) {
+		kvm_info("PVM: only the 4K host page granule is supported\n");
+		return;
+	}
+
+	/*
+	 * Kernel shadow roots retain the host's fixed 48-bit TTBR1
+	 * layout. Do not enable PVM with an incompatible host layout.
+	 */
+	if (VA_BITS != 48) {
+		kvm_info("PVM: only a 48-bit host VA layout is supported\n");
+		return;
+	}
+
+	/*
+	 * PVM borrows the host kernel's TTBR1 mappings for its kernel shadow
+	 * root. Keep hierarchical permissions enabled to prevent L2 from
+	 * accessing those L1 mappings.
+	 */
+	if (read_sysreg(tcr_el1) & TCR_HPD1) {
+		kvm_err("PVM: TTBR1 hierarchical permissions are required\n");
+		return;
+	}
+
+	/*
+	 * Shadow tables project guest EL1 permissions onto physical EL0, so
+	 * TCR_EL1.E0PD1 keeps the reserved kernel-address window inaccessible
+	 * to guest EL0. Without FEAT_E0PD the bit is RES0, so refuse to
+	 * enable PVM without that boundary. This does not restore complete
+	 * privilege isolation within an L2.
+	 */
+	mmfr2 = read_sanitised_ftr_reg(SYS_ID_AA64MMFR2_EL1);
+	if (!cpuid_feature_extract_unsigned_field(mmfr2, ID_AA64MMFR2_EL1_E0PD_SHIFT)) {
+		kvm_err("PVM: FEAT_E0PD is required for the guest kernel window\n");
+		return;
+	}
+
+	/*
+	 * Shadow entries use direct permissions. PVM leaves TCR2_EL1
+	 * unchanged and does not switch the host's permission overlays.
+	 * Assume uniform S1PIE and S1POE support across CPUs.
+	 */
+	mmfr3 = read_sanitised_ftr_reg(SYS_ID_AA64MMFR3_EL1);
+	if (cpuid_feature_extract_unsigned_field(mmfr3, ID_AA64MMFR3_EL1_S1PIE_SHIFT)) {
+		kvm_err("PVM: FEAT_S1PIE hosts are not supported\n");
+		return;
+	}
+
+	if (cpuid_feature_extract_unsigned_field(mmfr3, ID_AA64MMFR3_EL1_S1POE_SHIFT)) {
+		kvm_err("PVM: FEAT_S1POE hosts are not supported\n");
+		return;
+	}
+
+	ret = kvm_rv_timer_hyp_init();
+	if (ret) {
+		pr_err("pvm: failed to init kvm rv timer, err = %d\n", ret);
+		return;
+	}
+	if (kvm_pvm_is_configured())
+		static_branch_enable(&kvm_pvm_is_available);
+}
+
+void kvm_arm_destroy_pvm(void)
+{
+	if (kvm_pvm_is_configured())
+		static_branch_disable(&kvm_pvm_is_available);
+}
diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..bedd0f01f3ed 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -245,6 +245,10 @@ int __init kvm_set_ipa_limit(void)
 	if (!kvm_lpa2_is_enabled() && PAGE_SIZE != SZ_64K)
 		parange = min(parange, (unsigned int)ID_AA64MMFR0_EL1_PARANGE_48);
 
+	/* PVM uses stage-1 shadow tables and never installs a stage-2 root. */
+	if (is_pvm_mode())
+		goto set_limit;
+
 	/*
 	 * Check with ARMv8.5-GTG that our PAGE_SIZE is supported at
 	 * Stage-2. If not, things will stop very quickly.
@@ -264,6 +268,7 @@ int __init kvm_set_ipa_limit(void)
 		return -EINVAL;
 	}
 
+set_limit:
 	kvm_ipa_limit = id_aa64mmfr0_parange_to_phys_shift(parange);
 	kvm_info("IPA Size Limit: %d bits%s\n", kvm_ipa_limit,
 		 ((kvm_ipa_limit < KVM_PHYS_SHIFT) ?
