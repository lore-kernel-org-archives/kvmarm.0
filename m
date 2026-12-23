Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996610;
	b=OHruIAgXTiSWWFYM+c7XbKSgLkOcMKI0vDkhoT44LMYnuhf4VMPotRuuRV4nsmuFqW4I
	 lJ+QZND49b/zKe7dZnQ6NZ0He449NOHmXfhbXS+CyX4ht1yeY/dGgoGvGtJZQbqTIpFw3
	 qrxwSU5uIddoHSJDLix0QAgBnoU1xroHjQkqY1LkIw0qn8c93JB1sihc2IcPMFGERyPrW
	 dU6iaT55s1kWp4XfRupJVBOm0vk8TYFwXoUIO4OOxGsFHnPEA7fnRTET5ScsRWFBFFqie
	 Q5WPuw6ssl5/aH89LrmtRin1AoXLWgvwoyB7kRQcXOXEXcHGMRmql8lcQnDyldxMvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996610;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QeYBmlnMtAHnlAiHC9Yf5x+toGY5JQjdsE7edI1NtDQ=;
	b=Fwsp8kv2Oss44mzh2VviL1EEzOeMbNr+Sf3YWSx95OkStNM1geb27yLUkXtGNWzcIvUc
	 MAMnPjjoWMIpRNdmRGuYgYQJChyVAfELzyM8xsKvlU5pvoKUm3eYV+oGOKyLtTHoqg5SP
	 3yGqVCnP3fkK8JuzsyUGgV8t2ArLHs+RH0PJcT5qKTLrTDOgJ4yOqmWAlXy0rD91zi/cO
	 QgHTA7H6Y634/lzQAvN1CCygnC+Dd/Q4XD7udMZolreRi3WdzuI8HunrDFICMEGwBojUC
	 dxA2g+fBxHS8TVAOsmaXSYiGlPK/L/gq8PKtQiji1exrLYPaKfarfctnAWU571k208Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Tdok2Xv4;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A90B606A333
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A90B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Tdok2Xv4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QeYBmlnMtAHnlAiHC9Yf5x+toGY5JQjdsE7edI1NtDQ=;
	b=Tdok2Xv4vQHo/tYxTbza4a3uD54+6VHlDLiW9r0SZDn6Jh5Yd2ydDUjGbE0mch3eJHIjfMeZk
	Zga66epmTw02QmL//zAvJLPLJXEsHY3miUM4bIKtMwLbznMd+w+KorW/94QA3x1OOSLn8nwvu3N
	uyzLlQyNU8wUe8zR5l8z3LQ=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHWs6Mwnz12LDM;
	Wed, 23 Dec 2026 11:28:25 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 7CAEB40577;
	Wed, 23 Dec 2026 11:29:59 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:29:57 +0800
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
Subject: [RFC PATCH 00/86] KVM: arm64: Run guests at EL0 when EL2 is unavailable (PVM)
Date: Wed, 23 Dec 2026 11:28:08 +0800
Message-ID: <20261223032939.2588-1-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

Hi all,

Running KVM-based sandboxes inside an arm64 cloud VM (L1) normally
requires access to virtual EL2. The underlying CPU may lack support
for nested virtualization, or the cloud provider may not expose
virtual EL2 to L1.

This RFC introduces PVM (Pagetable-based Virtual Machine), a new
KVM/arm64 mode that allows a VMM in L1 to run an AArch64 guest
(L2) through /dev/kvm without virtual EL2 or changes to the
underlying hypervisor (L0). The name PVM is borrowed from the
x86 proposal [1].

In PVM mode, the L1 kernel runs at EL1, while both the L2 kernel and
L2 userspace execute at physical EL0. KVM tracks the virtual exception
level of each vCPU in software and uses stage-1 shadow page tables to
translate L2 virtual addresses directly to L1 physical addresses.

          +--------------+   +-----------------+-----------------+
  HW EL0  | L1 userspace |   |  L2 userspace   |    L2 kernel    |
          |     VMM      |   |  (virtual EL0)  |  (virtual EL1)  |
          +--------------+   +-----------------+-----------------+
                |  ^               |   ^             |   ^
        KVM_RUN |  | return  traps |   | ERET  traps |   | ERET
                v  |               v   |             v   |
          +------------------------------------------------------+
  HW EL1  |         L1 Linux with KVM/arm64 in PVM mode          |
          |  EL1 vectors  |  vCPU state  |  stage-1 shadow MMU   |
          +------------------------------------------------------+

          +------------------------------------------------------+
  HW EL2  |        L0 hypervisor (no virtual EL2 for L1)         |
          +------------------------------------------------------+

The VMM uses the existing KVM ioctls to create the VM, register
memory and run vCPUs. PVM reuses the KVM vCPU run loop, memory slots
and VGIC interrupt handling. On KVM_RUN, KVM enters L2 with ERET and
handles traps from L2, including accesses to EL1 system registers.

The L2 kernel requires no PVM-specific changes. For example, an SVC
from L2 userspace traps to L1. KVM saves the return address and
PSTATE in the guest's ELR_EL1 and SPSR_EL1, then resumes the L2
kernel at its synchronous exception vector. The L2 kernel's ERET
traps to L1, where KVM emulates the return to L2 userspace.

This RFC is based on v7.4-rc4, which we used for development and
testing. Patches 1-67 are sufficient to boot Linux in L2. For
testing, please apply all 86 patches to L1. The full series
includes fast paths for common traps and shadow MMU optimizations.

The series can also be fetched from

  https://github.com/kunkun-jiang/linux-arm64-pvm.git pvm-rfc-v1

Shadow page tables and isolation
================================

Without virtual EL2, L1 cannot use stage-2 translation for L2.
On a shadow fault with the L2 MMU enabled, KVM walks the L2 page
tables in software to obtain the intermediate physical address
(IPA). For guest RAM, KVM resolves the IPA through a memory slot
and installs a 4 KiB shadow mapping to the backing page in L1.

The L1 exception vectors must remain accessible while the shadow
tables are active. The shadow TTBR1 root therefore maps both
kernels. With 4 KiB pages and 48-bit virtual addresses in L1, the
last entry covers the upper 512 GiB. Reserving this entry for L2
allows a 39-bit L2 kernel to retain its usual virtual address layout.
CONFIG_KVM_PVM=y reserves this range at build time, even if PVM is
disabled at boot.

PVM sets APTable[0] and UXNTable in the table descriptors copied
from L1. These bits prevent data accesses and instruction fetches
at physical EL0 through the L1 mappings while preserving EL1 access.

PVM sets TCR_EL1.E0PD1 while running L2 userspace to prevent access
to the L2 kernel address space. It clears E0PD1 on entry to the L2
kernel, which also executes at physical EL0.

Shadow mappings combine the permissions required by virtual EL0
and EL1. PVM therefore cannot enforce the usual hardware privilege
boundary between the L2 kernel and its userspace.

PVM aims to protect L1 and other L2 VMs from a compromised sandbox.
Within a sandbox, the L2 kernel and its userspace form a single
trust domain. Mutually untrusted workloads require separate VMs.

Host and guest configuration
============================

PVM requires an L1 host without virtual EL2. If EL2 is available,
KVM selects its usual hardware backend. L1 requires 16-bit ASIDs,
FEAT_E0PD and hierarchical permissions for TTBR1 (TCR_EL1.HPD1 = 0).
PVM cannot run if L0 exposes FEAT_S1PIE or FEAT_S1POE to L1, even
if the L1 kernel leaves these features disabled.

Build the patched L1 kernel with the following options enabled.

    CONFIG_ARM64_4K_PAGES=y
    CONFIG_ARM64_VA_BITS_48=y
    CONFIG_ARM64_E0PD=y
    CONFIG_VIRTUALIZATION=y
    CONFIG_KVM=y
    CONFIG_KVM_PVM=y

Boot L1 with kvm-arm.mode=pvm on the kernel command line. Check
dmesg for "PVM mode initialized successfully" and verify that the
VMM can open /dev/kvm.

For L2, build a little-endian arm64 Linux Image with
CONFIG_ARM64_4K_PAGES=y and CONFIG_ARM64_VA_BITS_39=y.

Both kernels must use the same CONFIG_ARM64_MTE setting, as this
option affects how Linux programs TCR_EL1.TBI1. If L1 sets TBI1,
L2 must also set it when enabling its MMU. PVM does not expose MTE
to L2 in either configuration.

The following example boots L2 from L1 using QEMU and an arm64
initramfs (rootfs.cpio) containing /init. QEMU directs the guest
console to the current terminal.

    qemu-system-aarch64 -machine virt,gic-version=3 -accel kvm \
        -cpu host -smp 1 -m 1G -nographic -monitor none -nic none \
        -kernel Image -initrd rootfs.cpio \
        -append 'console=ttyAMA0 rdinit=/init'

Current limitations
===================

This initial implementation targets AArch64 Linux guests. Support
for several KVM features has been deferred to limit the scope of
the series.

  - The L2 kernel must run in virtual EL1h and L2 userspace in
    EL0t. PVM keeps SCTLR_EL1.A clear and does not expose PMUv3,
    SVE, pointer authentication, BTI, hardware debugging or
    virtual EL2 to L2.

  - PVM reports ID_AA64MMFR2_EL1.IDS as zero and injects UNDEF
    when L2 userspace reads a privileged ID register. This limits
    the guest CPU model, as Armv8.4-A and later require FEAT_IDST.

  - The VMM must create an in-kernel GICv3 before the first
    KVM_RUN. PVM emulates the CPU interface in software and
    supports only Group 1 interrupts with EOImode = 0.

  - PVM implements one timer per vCPU. The physical and virtual
    timer registers in L2 refer to the same timer, which signals
    interrupts only through the virtual timer PPI. KVM exposes
    only the virtual timer registers to the VMM in PVM mode.
    The VMM must use these registers to save and restore timer
    state.

  - With a 48-bit IPA space, the upper 512 GiB must remain outside
    all memory slots. PVM does not support guest_memfd.

  - PVM supports bitmap-based dirty logging only. Dirty rings and
    manual dirty log protection are unavailable. The VMM must pause
    all vCPUs and other guest memory writers before reading the
    bitmap and keep them paused until it has saved guest memory.

Documentation/virt/kvm/arm/pvm.rst describes the requirements in
more detail, including the MMIO accesses that may require userspace
emulation.

Patch organization
==================

  01-67  Functional implementation

    01-16  Switch host and guest state on L2 entry and exit
    17-21  Reflect exceptions and emulate HVC and ERET
    22-32  Emulate system registers and filter guest features
    33-37  Emulate the GICv3 CPU interface and deliver interrupts
    38-43  Emulate timers and counters
    44-50  Set up shadow page tables and manage shadow contexts
    51-53  Walk guest page tables, handle faults and switch shadow roots
    54-57  Handle host mapping changes, dirty logging and cache sync
    58-62  Handle instruction fetches, TLBI, AT, DC IVAC and MMIO
    63-67  Restrict guest features and enable PVM on eligible hosts

  68     Proposed sysfs interface

    /sys/module/kvm/pvm/mmus_per_vcpu controls the size of the
    VM-wide pool of user shadow contexts. The default is eight
    contexts per vCPU. KVM reads the setting at VM creation, so
    subsequent changes affect only new VMs.

  69-86  Optimizations

    69-73  Add fast paths for common traps in the vCPU run loop
    74-76  Allocate private ASIDs and reduce TLB flushes on switches
    77-79  Index shadow mappings to limit host-side invalidations
    80-85  Limit shadow invalidation when emulating guest TLBIs
    86     Limit TLB maintenance after shadow mapping updates

The series also affects the arm64 memory layout and CPU setup.
Patch 49 reserves the L2 kernel VA range. Patch 50 retains the
host page tables shared with PVM across memory hot-remove. Patch 67
changes the selection of Spectre-v2 mitigation vectors.

Patch 74 changes the arm64 ASID allocator. On hosts with 16-bit
ASIDs and no usable EL2, requesting PVM at boot reserves the upper
half of the ASID space even if PVM initialization later fails.

Patch 55 adds a hook to the KVM core so that PVM can write-protect
shadow mappings once per dirty-log batch. Patches 63 and 64 allow
architectures to opt out of dirty rings, manual dirty log protection
and guest_memfd, which the PVM shadow MMU does not support.

On a Kunpeng HIP09, we booted Linux v7.4-rc4 in L2 and tested shadow
page table updates, concurrent memory slot changes and TLB
invalidation across multiple vCPUs.

CPU performance
===============

We used UnixBench 6.0.1 to compare two configurations on the same
system.

L0 ran KVM in VHE mode in both configurations. For the baseline,
L0 ran the benchmark VM directly. For PVM, L0 ran an L1 VM without
virtual EL2, and KVM in L1 ran the benchmark VM at L2.

  Setup  VM                vCPUs     RAM
  KVM    L1 benchmark VM       4   8 GiB
  PVM    L1 PVM host          16  32 GiB
         L2 benchmark VM       4   8 GiB

L0 and the L1 PVM host ran the same kernel image, built with
CONFIG_KVM_PVM=y.
L0 backed the PVM host's 32 GiB of memory with 2 MiB huge pages.
L2 used 8 GiB of that memory.

Both benchmark VMs used the same Linux v7.4-rc4 kernel and initramfs
and ran with 4 KiB pages. CONFIG_ARM64_MTE was disabled in both the
L1 and L2 kernels.

Each VM had one NUMA node, one socket and one thread per core.
We pinned the 16 vCPUs of the L1 PVM host to 16 distinct physical
cores on one NUMA node and allocated all 32 GiB of its memory on
that node. QEMU's main and helper threads ran on separate cores.

For each run, we booted a fresh benchmark VM and executed the
following commands.

  ./Run -i 3 -c 1 dhry2reg whetstone-double
  ./Run -i 3 -c 4 dhry2reg whetstone-double

Each score is the median UnixBench index over five runs per
configuration. The loss is 100 * (1 - PVM / KVM), calculated from
the two medians.

  Test          Copies       KVM       PVM    Loss
  Dhrystone          1    6137.8    5957.3   2.94%
  Whetstone          1    1633.9    1592.6   2.53%
  Dhrystone          4   24325.1   23611.5   2.93%
  Whetstone          4    6476.4    6331.3   2.24%

Dhrystone and Whetstone spend most of their time in guest userspace.
These results are not representative of overall PVM performance.
Workloads that frequently trap to L1 incur substantially higher
overhead in the current implementation.

Several important performance optimizations, including PVCS and
direct-switch, are outside the scope of this RFC. We plan to
conduct a more comprehensive performance evaluation once these
optimizations are in place.

Future work
===========

We plan to extend PVM's feature set and improve guest performance
by reducing virtualization overhead.

  - PVCS would provide a per-vCPU page shared between KVM and a
    modified L2 kernel. The kernel could store its current task
    pointer in a field reserved for its own use. Loading the pointer
    from memory would avoid the trap to L1 on a read of SP_EL0.

  - With direct-switch, SVC and ERET would still trap to L1. The
    L1 exception handlers could resume L2 directly, bypassing the
    vCPU run loop. An ERET with a pending IRQ or SError would still
    follow the normal path. This optimization would require no
    changes to L2.

  - To support L2 kernels built with CONFIG_ARM64_VA_BITS_48=y,
    L1 could pass the bounds of the reserved virtual address range
    to L2 at boot. The L2 kernel would then adjust its virtual
    address layout to fit within that range.

  - ...

Questions for reviewers
=======================

  1. PVM allows cloud tenants to isolate sandboxes in separate KVM
     guests within a single cloud VM. It requires neither virtual EL2
     nor changes to the underlying hypervisor. Would the KVM/arm64
     community be open to supporting PVM upstream?

  2. Is it acceptable for the L2 kernel and its userspace to share
     a single trust domain if each sandbox runs in a separate VM?
     Are there other architectural constraints that would preclude
     upstream support for PVM?

  3. If this approach is suitable for KVM/arm64, which issues
     should take priority in the next revision?

[1] x86 PVM proposal
    https://lore.kernel.org/lkml/20240226143630.33643-1-jiangshanlai@gmail.com/

Thanks,
Kunkun

Kunkun Jiang (72):
  KVM: arm64: pvm: Add a static key for PVM mode
  KVM: arm64: pvm: Call VHE helpers directly from EL1
  KVM: arm64: pvm: Add guest context-switch assembly for EL1 hosts
  KVM: arm64: pvm: Define EL1 exception vectors for guest exits
  KVM: arm64: pvm: Install EL1 vectors around the PVM guest run
  KVM: arm64: pvm: Preserve the virtual PSTATE mode across guest runs
  KVM: arm64: pvm: Switch the virtual SP_EL1 through SP_EL0
  KVM: arm64: pvm: Keep guest DAIF masks in the vCPU context
  KVM: arm64: pvm: Add vCPU load and put operations for EL1 hosts
  KVM: arm64: pvm: Load guest FPSIMD state before entry
  KVM: arm64: pvm: Context-switch CPACR_EL1
  KVM: arm64: pvm: Context-switch SCTLR_EL1 across the guest run loop
  KVM: arm64: pvm: Save and clear the host generic authentication key
  KVM: arm64: pvm: Disable host debug events during guest execution
  KVM: arm64: pvm: Skip VDISR_EL2 save and restore
  KVM: arm64: pvm: Reflect SVC, BRK and PC/SP alignment faults to EL1
  KVM: arm64: pvm: Fetch guest instructions on UNKNOWN exceptions
  KVM: arm64: pvm: Emulate guest HVC instructions
  KVM: arm64: pvm: Emulate ERET
  KVM: arm64: pvm: Deliver pending virtual SErrors at guest entry
  KVM: arm64: pvm: Handle system register traps and SYS instructions
  KVM: arm64: pvm: Emulate EL1 exception state registers
  KVM: arm64: pvm: Emulate CurrentEL, SPSel and SP_EL0
  KVM: arm64: pvm: Virtualize guest DAIF accesses
  KVM: arm64: pvm: Emulate thread and context ID registers
  KVM: arm64: pvm: Initialize a software GICv3 without EL2
  KVM: arm64: pvm: Emulate ISR_EL1 accesses
  KVM: arm64: pvm: Emulate guest timer and counter accesses
  KVM: arm64: pvm: Expose the virtual timer and its IRQ to userspace
  KVM: arm64: pvm: Use the guest counter offset for PTP
  KVM: arm64: pvm: Decouple shadow page table geometry from IPA size
  KVM: arm64: pvm: Encode shadow permissions in stage-1 descriptors
  KVM: arm64: pvm: Use EL1 TLB maintenance for shadow tables
  KVM: arm64: pvm: Manage the lifetime of the user shadow MMU pool
  KVM: arm64: pvm: Pin and reclaim user translation contexts
  KVM: arm64: Add CONFIG_KVM_PVM to reserve the last TTBR1 PGD entry
  KVM: arm64: pvm: Manage shadow roots for guest kernel mappings
  KVM: arm64: pvm: Walk guest stage-1 tables
  KVM: arm64: pvm: Install shadow mappings on guest faults
  KVM: arm64: pvm: Switch shadow translation state at guest entry
  KVM: arm64: pvm: Invalidate shadow aliases on host mapping changes
  KVM: arm64: pvm: Write-protect shadow mappings after a dirty-log batch
  KVM: arm64: pvm: Treat GFNs as young for MMU notifier aging
  KVM: arm64: pvm: Synchronize guest caches across shadow contexts
  KVM: arm64: pvm: Retry failed instruction fetches through guest memory
  KVM: arm64: pvm: Emulate basic EL1 TLBI operations
  KVM: arm64: pvm: Emulate AT S1E1R with the guest walker
  KVM: arm64: pvm: Emulate DC IVAC and reflect EL0 cache traps
  KVM: arm64: pvm: Recover missing MMIO abort syndrome information
  KVM: Allow architectures to restrict dirty logging modes
  KVM: arm64: pvm: Restrict memory backing and pre-fault requests
  KVM: arm64: pvm: Limit guest features to the EL1 execution model
  KVM: arm64: pvm: Reject SError injection with a syndrome
  KVM: arm64: pvm: Enable PVM on compatible EL1 hosts
  KVM: arm64: pvm: Set the user shadow pool multiplier for new VMs
  KVM: arm64: pvm: Handle common sysreg traps in the vCPU run loop
  KVM: arm64: pvm: Deliver guest SVCs in the vCPU run loop
  KVM: arm64: pvm: Emulate guest ERET in the vCPU run loop
  KVM: arm64: pvm: Handle counter reads in the vCPU run loop
  KVM: arm64: pvm: Allocate private hardware ASIDs for shadow
    translations
  KVM: arm64: pvm: Scope shadow TLB invalidation to the affected
    contexts
  KVM: arm64: pvm: Reduce full TLB flushes around TTBR switches
  KVM: arm64: pvm: Index shadow leaves and page-table dependencies
  KVM: arm64: pvm: Invalidate shadow mappings through reverse indices
  KVM: arm64: pvm: Batch TLB maintenance for reverse-map invalidation
  KVM: arm64: pvm: Scope single-address guest TLB invalidations
  KVM: arm64: pvm: Preserve global mappings on guest ASID invalidation
  KVM: arm64: pvm: Skip ASID walks of proven global-only kernel shadows
  KVM: arm64: pvm: Batch TLB maintenance when removing ASID mappings
  KVM: arm64: pvm: Emulate range and Outer Shareable TLBIs
  KVM: arm64: pvm: Batch targeted invalidation of kernel shadow ranges
  KVM: arm64: pvm: Limit TLB maintenance after a shadow leaf fault

Qinxiong Yang (4):
  KVM: arm64: pvm: Use EL1 state for exception recovery and panic
  KVM: arm64: pvm: Emulate the GICv3 CPU interface
  KVM: arm64: Dispatch pending AArch64 EL1 IRQ exceptions
  KVM: arm64: pvm: Deliver VGIC interrupts without hardware LRs

Tong Lu (3):
  KVM: arm64: pvm: Back the guest virtual timer with an hrtimer
  KVM: arm64: pvm: Handle WFx traps and virtual timer wakeups
  KVM: arm64: pvm: Trace software timer expiry and IRQ line updates

Xiaodong Xie (6):
  KVM: arm64: pvm: Emulate EL1 translation registers
  KVM: arm64: pvm: Emulate SCTLR_EL1
  KVM: arm64: pvm: Emulate CPACR_EL1
  KVM: arm64: pvm: Emulate cache discovery and maintenance operations
  KVM: arm64: pvm: Stub guest debug register accesses
  KVM: arm64: pvm: Filter guest ID registers and userspace writes

Yuyi Hu (1):
  KVM: arm64: Share AArch64 exception entry calculations

 Documentation/ABI/testing/sysfs-kernel-pvm    |   18 +
 .../admin-guide/kernel-parameters.txt         |    9 +
 Documentation/arch/arm64/memory.rst           |   15 +
 Documentation/virt/kvm/api.rst                |   12 +
 Documentation/virt/kvm/arm/index.rst          |    1 +
 Documentation/virt/kvm/arm/pvm.rst            |   59 +
 Documentation/virt/kvm/devices/vcpu.rst       |   10 +
 MAINTAINERS                                   |    1 +
 arch/arm64/include/asm/assembler.h            |    2 +-
 arch/arm64/include/asm/esr.h                  |    9 +
 arch/arm64/include/asm/insn.h                 |    4 +
 arch/arm64/include/asm/kvm_asm.h              |   13 +-
 arch/arm64/include/asm/kvm_emulate.h          |  138 +++
 arch/arm64/include/asm/kvm_hcall.h            |    4 +-
 arch/arm64/include/asm/kvm_host.h             |   77 +-
 arch/arm64/include/asm/kvm_hyp.h              |    1 +
 arch/arm64/include/asm/kvm_mmu.h              |    9 +-
 arch/arm64/include/asm/kvm_pgtable.h          |   56 +-
 arch/arm64/include/asm/kvm_pvm.h              |   40 +
 arch/arm64/include/asm/memory.h               |   14 +-
 arch/arm64/include/asm/sysreg.h               |    9 +
 arch/arm64/include/asm/virt.h                 |   15 +
 arch/arm64/kernel/asm-offsets.c               |    6 +
 arch/arm64/kernel/proton-pack.c               |    7 +-
 arch/arm64/kvm/Kconfig                        |   16 +
 arch/arm64/kvm/Makefile                       |    3 +
 arch/arm64/kvm/arch_timer.c                   |   89 +-
 arch/arm64/kvm/arm.c                          |  234 +++-
 arch/arm64/kvm/debug.c                        |    3 +
 arch/arm64/kvm/emulate-nested.c               |   62 +-
 arch/arm64/kvm/fpsimd.c                       |   17 +-
 arch/arm64/kvm/guest.c                        |   22 +-
 arch/arm64/kvm/handle_exit.c                  |  124 +-
 arch/arm64/kvm/hyp/exception.c                |   79 +-
 arch/arm64/kvm/hyp/include/hyp/adjust_pc.h    |   75 +-
 arch/arm64/kvm/hyp/include/hyp/fault.h        |    6 +
 arch/arm64/kvm/hyp/include/hyp/switch.h       |  404 ++++++-
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h    |   19 +-
 arch/arm64/kvm/hyp/pgtable.c                  |  377 +++++-
 arch/arm64/kvm/hyp/pvm-entry.S                |  182 +++
 arch/arm64/kvm/hyp/pvm-switch.S               |  188 +++
 arch/arm64/kvm/hyp/vhe/Makefile               |    2 +
 arch/arm64/kvm/hyp/vhe/debug-sr.c             |    6 +
 arch/arm64/kvm/hyp/vhe/switch.c               |  331 +++++-
 arch/arm64/kvm/hyp/vhe/tlb.c                  |   43 +
 arch/arm64/kvm/hypercalls.c                   |    4 +
 arch/arm64/kvm/inject_fault.c                 |   15 +-
 arch/arm64/kvm/mmu.c                          |  493 +++++++-
 arch/arm64/kvm/ptdump.c                       |    2 +-
 arch/arm64/kvm/pvm/at.c                       |  103 ++
 arch/arm64/kvm/pvm/cache.c                    |  109 ++
 arch/arm64/kvm/pvm/exception.c                |  174 +++
 arch/arm64/kvm/pvm/mmu.c                      | 1010 +++++++++++++++++
 arch/arm64/kvm/pvm/mmu.h                      |  152 +++
 arch/arm64/kvm/pvm/pvm.c                      |  113 ++
 arch/arm64/kvm/pvm/pvm.h                      |   19 +
 arch/arm64/kvm/pvm/rmap.c                     |  707 ++++++++++++
 arch/arm64/kvm/pvm/rmap.h                     |   69 ++
 arch/arm64/kvm/pvm/rv_timer.c                 |  617 ++++++++++
 arch/arm64/kvm/pvm/rv_timer.h                 |   79 ++
 arch/arm64/kvm/pvm/tlbi.c                     |  384 +++++++
 arch/arm64/kvm/pvm/tlbi.h                     |   38 +
 arch/arm64/kvm/pvm/trace_rv.h                 |  100 ++
 arch/arm64/kvm/pvm/vgic.c                     |  397 +++++++
 arch/arm64/kvm/pvm/walk.c                     |  459 ++++++++
 arch/arm64/kvm/reset.c                        |    5 +
 arch/arm64/kvm/sys_regs.c                     |  886 +++++++++++++--
 arch/arm64/kvm/sys_regs.h                     |    5 +
 arch/arm64/kvm/vgic-sys-reg-v3.c              |    9 +
 arch/arm64/kvm/vgic/vgic-init.c               |   32 +-
 arch/arm64/kvm/vgic/vgic-mmio-v3.c            |   39 +-
 arch/arm64/kvm/vgic/vgic-v3.c                 |   46 +-
 arch/arm64/kvm/vgic/vgic.c                    |   32 +-
 arch/arm64/kvm/vgic/vgic.h                    |    5 +
 arch/arm64/mm/context.c                       |   15 +-
 arch/arm64/mm/mmu.c                           |    4 +-
 include/kvm/arm_arch_timer.h                  |    2 +-
 include/linux/kvm_host.h                      |   23 +
 virt/kvm/kvm_main.c                           |   33 +-
 79 files changed, 8603 insertions(+), 388 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-pvm
 create mode 100644 Documentation/virt/kvm/arm/pvm.rst
 create mode 100644 arch/arm64/include/asm/kvm_pvm.h
 create mode 100644 arch/arm64/kvm/hyp/pvm-entry.S
 create mode 100644 arch/arm64/kvm/hyp/pvm-switch.S
 create mode 100644 arch/arm64/kvm/pvm/at.c
 create mode 100644 arch/arm64/kvm/pvm/cache.c
 create mode 100644 arch/arm64/kvm/pvm/exception.c
 create mode 100644 arch/arm64/kvm/pvm/mmu.c
 create mode 100644 arch/arm64/kvm/pvm/mmu.h
 create mode 100644 arch/arm64/kvm/pvm/pvm.c
 create mode 100644 arch/arm64/kvm/pvm/pvm.h
 create mode 100644 arch/arm64/kvm/pvm/rmap.c
 create mode 100644 arch/arm64/kvm/pvm/rmap.h
 create mode 100644 arch/arm64/kvm/pvm/rv_timer.c
 create mode 100644 arch/arm64/kvm/pvm/rv_timer.h
 create mode 100644 arch/arm64/kvm/pvm/tlbi.c
 create mode 100644 arch/arm64/kvm/pvm/tlbi.h
 create mode 100644 arch/arm64/kvm/pvm/trace_rv.h
 create mode 100644 arch/arm64/kvm/pvm/vgic.c
 create mode 100644 arch/arm64/kvm/pvm/walk.c


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
