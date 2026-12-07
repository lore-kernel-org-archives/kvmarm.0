Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616531;
	b=HhBSKNnIwTOAo0czgoK5pmk3WFhqhfR+UWAd3vfJZgBs2os/U6yu0NUrSX/iefozNy25
	 kQSfy2BSm0OULUUhtDMAKhmDd1My4IxMDvATtipoUvgroABCtpTfHL8B81e1zYw7cQl74
	 W4IJqr5lmfhC0ZWtXYKIHLBMd++UFwYFehvV9wLAme7UBzC/viK2rloRq+wuXIOhgYZSp
	 +cxf4U490OSet1Hybi3+8WkZ06QBMgoMC9AuIMHgMdoi1skKPIoah2XMVp9oA9+yV1zTZ
	 emW05CIelN6yNYPMHQ7Ga7Yg3cOUqiQm9nknvfxpATvHtpTTXt9vc9bH0JlTfm0h7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616531;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p6ylGhFPPlc9CnOfHR1QUEcyQQdoWYB5iQe9NOMa8Zc=;
	b=RanEGGgpcFNA2byKI7fjtGZPadE8LMd8z80/1X3wG4wq8Zt+cfJc/OEFD5cmlXOORfie
	 hmkf2Amspkm2vMRODYwXxncqxWsAGfFIY+haGTtCdy0t54AWtoiI1Rp4jh3IeWKR6w0DW
	 c9rnpGu9B4poDARbbN9kkB0WePsvXcYQYLwLTPlW4C2ykd5aRM7FUAio2xLH3PXCV6nO/
	 a8R6psz1LNIMOK1EmshpsZYOtmktvNAtX63ps3kduq/aZhmm+unC+xkXa/kO1xjz+qCda
	 4GNlCUds8kdz3LOSShY5x2PXDQhTmqId15TvpGKHDMGMrMPBZmYbkCo5VYyNi1yfcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZOzMWwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB18606A31D;
	Mon,  7 Dec 2026 04:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZOzMWwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39111F0093B;
	Mon,  7 Dec 2026 04:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616530;
	bh=p6ylGhFPPlc9CnOfHR1QUEcyQQdoWYB5iQe9NOMa8Zc=;
	h=From:To:Subject:Date;
	b=FZOzMWwKy20SIykR74iRKHxyjvDqJKQselNLRFwPgZ1Pa52QmpPH6bObutwURrApy
	 hu09gcnth9WZsTDUjTvi0veLcZ8xJcLSsWAytbdRTcVCddobXCiH80XcM7nYv/xMMJ
	 4dowAkmGD6U4z+HLN0AlPPxG1GlttWchpGvzeHlv+4pOLuk5L0x43Ug1FyOFvCBkHK
	 LkWs5QE98Agd39hDhXTNfONA6dbG9KDZ9WDSzJa53uaJQO35tJymqHh3hX1eiMXayL
	 n0wuCbXU4a4IWqvpVs6Q3rFoqHm3/Sjl+SKEV1n/ow/m/ybnL0aYbyepX0qYY+Dkh+
	 aEOrUYjWlGI4A==
From: Pasha Tatashin <tatashin@kernel.org>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	Pasha Tatashin <tatashin@kernel.org>,
	Ackerley Tng <ackerleytng@google.com>,
	Alexander Graf <graf@amazon.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>,
	Chris Down <chris@chrisdown.name>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>,
	David Woodhouse <dwmw2@infradead.org>,
	James Gowans <jgowans@amazon.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Maximillian Heyne <mheyne@amazon.de>,
	Mike Rapoport <rppt@kernel.org>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Pranjal Shrivastava <praan@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Praveen Kumar <kpraveen.lkml@gmail.com>,
	Sagi Shahar <sagis@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Saravanan D <saravanand@crusoe.ai>,
	Sourabh Jain <sourabhjain@linux.ibm.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Tycho Andersen <Tycho.Andersen@amd.com>,
	Vipin Sharma <vipinsh@google.com>,
	Vishal Annapurve <vannapurve@google.com>,
	Zhu Yanjun <yanjun.zhu@linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Rientjes <rientjes@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Kevin Tian <kevin.tian@intel.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Paul Turner <pjt@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chao Gao <chao.gao@intel.com>,
	Dan Williams <djbw@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	James Morse <james.morse@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Will Deacon <will@kernel.org>
Subject: [RFC v2] OrphanVM: The Caretaker approach for Live Update
Date: Sun,  6 Dec 2026 23:08:43 -0500
Message-ID: <20261207040844.3940737-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Hi all,

OrphanVM: The Caretaker approach for Live Update
================================================

Status: RFCv2. Design proposal for discussion, no patches attached. It
succeeds the KVM Caretaker layer of RFCv1 [2] but keeps the lower layers
of that design.

Terminology
===========

Machine Owner (MO): the full host Linux kernel instance that owns the
physical machine: all physical hardware (PCI devices, IOMMU, interrupt
remapping, consoles, ACPI), the read-write KHO tree, LUO session
lifecycles, and every pCPU and memory page that has not been lent out.
Exactly one MO is active on the machine at any time.

MOn (MO1, MO2, ..., MOn): successive generations of the Machine Owner
across live updates (MO1 -> kexec -> MO2 -> ... -> MOn). The index n is
temporal: only one MOn runs at a time. For a single live update, MO1 is
the outgoing host kernel and MO2 is the incoming host kernel.

Linux Caretaker (LC): a transient, minimal Linux kernel instance
(mainline KVM plus a lightweight userspace VMM) launched by MO on LUO
preserved pCPUs and LUO preserved private memory to keep guest VMs
executing while MO goes through kexec. An LC owns no physical hardware,
reads KHO strictly read-only, and uses only resources lent to it by MO.

LCn (LC1, LC2, ..., LCn): distinct Linux Caretaker instances running
concurrently during a single live update (one per VM in 1:1 mode, or one
per group of VMs in 1:N mode). Unlike MOn, the index n is spatial
(per-instance): LC1..LCn execute side by side on pairwise-disjoint
slices of preserved pCPUs and private RAM while MO1 transitions into
MO2, and each LCn is torn down once MO2 reclaims its VMs.

Hop: the handoff of a VM, meaning its pCPUs and its vCPUs together, from
one kernel to another (MO1 -> LCn or LCn -> MO2).

Blackout: an interval in which the vCPUs of a VM execute no guest code,
measured from the first vCPU leaving guest mode in the source kernel to
the last vCPU re-entering guest mode in the destination kernel.

Management Gap: the interval in which the host has no functioning
control plane: from MO1 starting kexec until MO2 is ready to take the
VMs back. With LC1..LCn, the VMs keep running through it.

TL;DR
=====

What: during a host live update each VM is handed to an LC, a minimal
Linux kernel with mainline KVM and a small VMM on preserved pCPUs, while
the MO host kernel goes through kexec.

Cost: LC boots outside blackout with a small private RAM footprint, owns
no hardware, and borrows guest_memfd RAM and BARs through PFN-mode
dma-buf mappings over a read-only KHO tree.

Result: in our experiments total blackout is under 50 ms per hop (MO1 ->
LC, then LC -> MO2), pCPUs and vCPUs together (with room for further
optimization), even for VMs with hundreds of CPUs and terabytes of
memory.

Why: unmodified KVM replaces the KVM Caretaker of RFCv1 [2]. That gives
faster delivery to production and upstream, and handles VM exits that
need a userspace VMM. Further benefits include the CPU security
mitigations Linux has accumulated, kvmclock continuity, and architecture
support that comes from KVM, with no caretaker engine per architecture.

Trade-off: LC has a larger memory footprint and is a bigger hypervisor
than the KVM Caretaker. That design is not our active focus, but it
stays viable if security such as a formally verifiable hypervisor,
footprint or other reasons make it worth implementing. It would reuse
the same lower layers as LC (Section 1.5).

1. Background and Prior Proposals
=================================

Orphaned VMs are virtual machines that keep executing while the host
kernel underneath them is replaced with live update. During that window
there is no host kernel and no VMM to service the guest, so something
else has to. The prior proposals and this RFC differ mainly in what that
something is.

1.1 Initial design proposal (April 2026)
----------------------------------------

The first proposal [1] introduced Orphaned VMs and the Caretaker: a
userspace-supplied, identity-mapped, bare-metal ELF, loaded with
KVM_SET_CARETAKER and permanently interposed on HOST_RIP. KVM and the
Caretaker shared state through a Caretaker Control Block (.ccb). The
Caretaker handled a minimal set of VM exits by itself while the host
kernel was away.

1.2 RFCv1 PoC patch series (September 2026)
-------------------------------------------

RFCv1 patches [2] replaced the externally injected ELF with an in-kernel
KVM Caretaker. It was built from kernel sources into isolated linker
sections (.text.cpu_preserved, .data.cpu_preserved), with modpost and
objtool enforcing that preserved code references nothing outside them.
The series had four layers:

1. State preservation via LUO for kvmfd, guest_memfd, vcpufd.
2. Physical CPU preservation via LUO, keeping selected CPUs running
   independently across host kexec.
3. On-core scheduling framework on preserved CPUs while the host kernel
   is absent.
4. KVM Caretaker engine, a bare-metal VM-exit loop for Intel VMX, AMD
   SVM and ARM64 VHE.

It was tested on Intel Xeon Granite Rapids-AP, AMD EPYC Turin and ARM
Neoverse V2.

1.3 LPC'26 presentations (October 2026)
---------------------------------------

The LPC'26 KVM Microconference discussions [3, 31] did not question the
goal, but they questioned the cost of Layer 4: duplicating KVM's world
switch, kvm_vcpu state and interrupt-controller emulation; the
maintainability, testability and bug-patching burden of pulling more of
KVM into a separate caretaker; and the fact that handling the long tail
of VM exits (especially MMIO and emulated devices) for non-curated
guests pushes the caretaker toward needing userspace and much of KVM
anyway.

1.4 This proposal: the Linux Caretaker
--------------------------------------

This proposal is driven by that feedback and by the goal of a much
faster path to real workloads and to upstream Linux. Instead of building
and maintaining a second, stripped-down hypervisor inside
.text.cpu_preserved, we spawn a minimal, dedicated, full Linux kernel
instance for the duration of the host live update. It runs mainline KVM
and a minimal userspace VMM (for example Cloud Hypervisor). We call it
the Linux Caretaker or LC. Because LC reuses KVM as it is, the kernel
changes reduce to a handful of small, standalone primitives (Section 6),
most of them useful for Live Update with or without a caretaker.

Measured and target properties:

- Boot time: < 0.1 s. LC is minimal and owns zero physical devices: no
  PCI probing, no device drivers, no IOMMU, storage or network
  initialization. LC boot runs entirely outside the VM blackout window,
  while the VM continues to execute in the outgoing host kernel (MO1).
- Memory footprint: 128 MiB per VM for a dedicated LC per VM (1:1). An
  LC can optionally be shared by several VMs (1:N) to amortize the
  overhead further for small or high-density multi-tenant VMs.
- Total blackout: under 50 ms, in our experiments, even for the largest
  VMs (hundreds of CPUs, terabytes of memory). This includes
  transferring both the physical CPUs (pCPUs) and the vCPUs together in
  one hop. There is one < 50 ms hop for MO1 -> LC and one < 50 ms hop
  for LC -> MO2; the host kexec itself runs outside blackout. Batched
  parallel CPU hotplug, parallel vCPU restore and pre-warmed VMM state
  keep each hop under 50 ms.

1.5 Status of the KVM Caretaker
-------------------------------

The KVM Caretaker design is not dead and not without merit. It keeps
real advantages: a much smaller TCB, no vCPU state handoff, and no
second kernel image. It is simply not our active focus right now.

The lower-layer primitives are shared between the two designs: KHO and
LUO, cpu_preserve and kvm_luo. We are upstreaming them as standalone
series (Section 6), so a minimal bare-metal Caretaker remains viable in
the future on the same foundations.

1.6 Alternative approach: multi-root
------------------------------------

Presented at LPC'21 as a multi-root update [30], this design avoids
kexec blackout entirely. The outgoing host kernel (Hyper1) boots a new
full host kernel (Hyper2) beside itself on the same machine, moves VMs
directly in a single hop (Hyper1 -> Hyper2) with no Management Gap, and
then shuts down. Avoiding kexec and needing only one hop are attractive,
but running two peer host kernels on bare metal brings hard problems:

- Two full host kernels contend for singleton platform resources that
  cannot be partitioned: ACPI power management, I/O-APICs, legacy
  timers, consoles, UEFI runtime services and platform-wide error
  handling such as broadcast MCEs.
- Hyper2 must boot while Hyper1 still owns the PCI hierarchy, IOMMU
  tables and interrupt remapping. Handing live device ownership, PCI
  config space, DMA remapping and interrupt routing directly between two
  running kernels' drivers, without resetting devices or racing live DMA
  and PCIe events, is deeply intrusive across PCI, VFIO and IOMMU.
- Two full host userspace stacks and orchestrators run at the same time,
  contending for host NICs, local storage and management endpoints
  during the overlap.
- Hyper2 has to initialize as a full host kernel without a platform
  reset while Hyper1 still owns part of the hardware, and Hyper1 must
  later shut down and hand off the hardware boot CPU without disturbing
  Hyper2.

LC keeps the side-by-side execution idea of multi-root while dropping
peer ownership: an LC never acts as a second Machine Owner and never
touches global machine state (Section 4.1). Accepting host kexec and two
< 50 ms hops (MO1 -> LCn -> MO2) guarantees that only one Machine Owner
exists at any instant, so device preservation and host update follow the
regular Live Update path unchanged.

2. Motivation
=============

2.1 Why Live Migration is not enough
------------------------------------

Live Migration has been the standard answer to host maintenance. It
fails for a growing part of modern infrastructure:

- GPUs, TPUs and similar accelerators are assigned directly with VFIO.
  They carry opaque, vendor-specific internal state and large onboard
  memory (HBM/VRAM) whose writes the host cannot track without
  specialized vendor migration drivers (and whose write rate makes
  network convergence impractical anyway), while in-flight DMA cannot
  follow the VM to another host.
- Migration needs extra capacity across the fleet: a spare host with the
  same free CPUs, memory and devices, plus the network bandwidth to copy
  and converge terabytes of guest memory. For large or
  accelerator-attached VMs that capacity is expensive or does not exist.
- For confidential VMs, guest memory is encrypted with ephemeral
  platform-local keys that include the physical address in the
  encryption tweak, and integrity metadata is tied to that physical
  address. The host cannot directly copy or relocate encrypted pages:
  live migration requires guest opt-in and heavyweight vendor-specific
  re-encryption protocols (such as a Migration TD or Migration Agent),
  and is unavailable when migration is disallowed by policy or with
  confidential pass-through devices. Updating the host in place never
  moves the memory.

2.2 Why Live Update alone still has a long blackout
---------------------------------------------------

Live Update keeps the VM on its host. KHO and LUO preserve guest_memfd
memory and pass-through device state in RAM across kexec, so nothing is
copied and devices are not reset. That addresses capacity and device
state. It does not address downtime.

With pause-and-resume Live Update the vCPUs are paused before kexec and
resumed only after the new kernel has booted, re-initialized the host,
restarted userspace and restored the VM. The host kernel kexec and the
userspace restart sit on the critical path while the vCPUs remain
paused. On large hosts this is an unacceptable blackout window even
after aggressive boot-time work.

The devices keep running during that window but the guest does not.
Pass-through NIC queues overflow, storage and accelerator timeouts fire,
and guest watchdogs notice.

2.3 Orphaned VMs take the host off the critical path
----------------------------------------------------

An OrphanVM keeps its vCPUs running on physical CPUs that the rebooting
kernel does not touch, and a caretaker services them until the new host
kernel is ready to take them back. The host kexec no longer contributes
to guest downtime. The design question has always been what the
caretaker is.

3. Architecture: Machine Owner and Linux Caretaker
==================================================

The Linux Caretaker architecture is designed to be
architecture-independent: its core boundaries (read-only KHO,
LUO-preserved FD resources, PFN-mode dma-buf mappings and physical CPU
preservation) apply equally across CPU architectures. The current
prototype has been built and verified on x86_64 servers across both
Intel Xeon 6900P-series and AMD EPYC 9005-series platforms. As a result,
some low-level boot and interrupt details in this document use x86_64 as
the concrete example, while non-x86 architectures, especially arm64, are
first-class targets.

3.1 System architecture
-----------------------

 +---------------------------------+   +---------------------------------+
 | MACHINE OWNER (MO1, then MO2)   |   | LINUX CARETAKER (LC1..LCn)      |
 | one active instance; owns all   |   | transient; ~128 MiB per VM;     |
 | hardware and preserved memory   |   | fast boot; owns no hardware     |
 |                                 |   |                                 |
 | userspace: orchestrator, VMM,   |   | userspace: /init + minimal VMM  |
 | device control plane            |   | (e.g. Cloud Hypervisor)         |
 | kernel: KVM, guest_memfd, VFIO, |   | kernel: mainline KVM (minimal); |
 | iommufd, PCI, IOMMU, IRQ remap  |   | no IOMMU, no PCI, no VFIO       |
 | KHO: read-write                 |   | KHO: read-only (kho_is_ro())    |
 | LUO: preserve, retrieve, finish |   | LUO: retrieve, finish, freeze   |
 | direct map/vmemmap: host RAM    |   | direct map/vmemmap: LC RAM only |
 +----+---------------------+------+   +------+---------------------+----+
      |                     |                 |                     |
      |                     +- userspace IPC -+                     |
      |         (e.g. SHM mailbox: control, state, logs)            |
      | read-write                                        read-only |
      v                                                             v
 +-----------------------------------------------------------------------+
 | KHO tree + LUO sessions: written by MO1, never modified by LC         |
 | guest_memfd extents, vmfd, vcpufd records, pi_desc, VFIO BARs,        |
 | IOMMU and IRTE state, preserved pCPU records                          |
 +-----------------------------------+-----------------------------------+
                                     | extents read through read-only KHO
                                     v
 +-----------------------------------------------------------------------+
 | Unified PFN-mode dma-buf exporter in LC: VM_PFNMAP, no struct page    |
 +-----------------------+-----------------------+-----------------------+
 | guest RAM             | PCI BAR MMIO          | other guest ranges    |
 | (guest_memfd)         | (VFIO devices)        | (firmware, shared     |
 | WB, 1G / 2M / 4K      | UC (MMIO)             | transport, ...)       |
 +-----------------------+-----------------------+-----------------------+
 pCPU slices (cpu_preserve): online masks are pairwise disjoint
 +-----------------------+-----------------------+-----------------------+
 | MO housekeeping CPUs  | LC boot CPU (one/LC)  | guest pCPUs           |
 | MO1 -> MO2            | MO1 -> LC -> MO2      | MO1 -> LC -> MO2      |
 +-----------------------+-----------------------+-----------------------+

MO and LC share nothing except what the picture shows: the KHO tree and
LUO sessions, which only MO writes; the LUO-preserved FD resources LC
borrows (with guest physical ranges mapped via the PFN-mode dma-buf
exporter); and whatever userspace communication channel MO and LC set
up. CPUs are never shared: each pCPU is online in exactly one kernel at
any time. LC's direct map and vmemmap cover only its own private RAM;
host RAM, guest RAM and device MMIO are absent from both and are reached
only through the PFN-mode dma-buf exporter using LUO-preserved VM
FD-based resources.

3.2 LC boot environment in more detail
--------------------------------------

- Image. vmlinux_caretaker is built with an allnoconfig-based
  configuration. It enables SMP, CPU hotplug, KVM, the CPU mitigations,
  read-only KHO, LUO. It has no PCI, no block layer, no network stack
  beyond local sockets, no modules, no kexec and no /dev/mem.
- Loading and entry. MO1 places the ELF segments, boot_params and the
  command line in LC's preserved RAM. The boot CPU is started through
  cpu_preserve directly at the 64-bit entry (startup_64). There is no
  firmware, no real mode and no decompressor on this path, and no device
  to probe afterwards. That is why LC boots in < 0.1 s.
- Command line. MO1 passes kho_ro=<fdt_pa> and liveupdate=on to enter
  read-only KHO mode, and maxcpus=1 so LC starts on its boot CPU only
  while its possible CPU mask includes the guest pCPUs (brought online
  later in Section 5.2); read-only KHO mode itself can also enforce
  boot-CPU-only startup directly.
  - x86_64. MO1 passes a host-calibrated tsc_early_khz=<khz> with
    tsc=reliable (LC has no secondary clocksource to calibrate or check
    the TSC against) and no_ipi_broadcast=1 to forbid shorthand IPIs
    that would reach CPUs of other domains (read-only KHO mode can also
    enforce non-broadcast IPIs directly).
- Platform and CPU discovery. LC needs no firmware or ACPI tables:
  cpu_preserve wakes preserved pCPUs directly into 64-bit entry, and the
  target design discovers LC's allowed CPU topology from the read-only
  KHO handover (while disabling legacy PIC, PIT and power-management
  probing).
- Memory map. The e820 map lists LC's private RAM. Host RAM, guest RAM
  and device MMIO are not described at all. LC therefore has no struct
  page and no direct-map entry for anything it does not own, and
  LUO-preserved FD resources (Section 4) are the only way to reach
  anything else, with guest RAM and device MMIO exposed to LC's VMM and
  guest through a PFN-mode dma-buf exporter.
- Console. There is no hardware UART; userspace collects logs over its
  chosen channel, such as a shared-memory ring buffer or ramoops.

4. Core Principle: LC Never Owns Hardware
=========================================

Two rules define the architecture. LC never owns hardware. And
everything LC needs from the physical machine on behalf of the guest
reaches it through LUO-preserved FD resources, with guest physical
ranges exposed to LC's VMM and guest through a PFN-mode dma-buf
exporter.

4.1 Hardware non-ownership invariant
------------------------------------

LC has no PCI subsystem (compiled out), no IOMMU or VFIO drivers, no
device probing, binding, reset or config-space access, no I/O-APIC
ownership, no legacy timers, RTC or UART consoles, no external
networking stack, and no ACPI power-management control.

What LC does own is small and CPU-local: the pCPUs it was given, and its
private RAM. Everything else is either invisible to LC or reached only
through LUO-preserved FD resources (with guest memory and BARs exposed
to the VMM and guest via PFN-mode dma-buf mappings).

The invariant keeps the rest of the design simple. Device, IOMMU and
interrupt-remapping state have exactly one owner chain, MO1 -> KHO ->
MO2, and LC is not on it.

The invariant also resolves the global-state obstacle of side-by-side
multi-root live update (Section 1.6 [29, 30]). Because an LC never owns
or touches global machine state and uses only resources lent by MO,
device preservation and the live update procedure work from MO's point
of view the same way as in a regular live update.

4.2 Unified LC mappings through a dma-buf exporter
--------------------------------------------------

A caretaker needs guest RAM, the BARs of pass-through devices and a few
other physical ranges. We do not want to change the KHO tree for LC's
benefit, overload the generic page-owning memory handlers with a
non-owning mode, expose /dev/mem, or give LC access to IOMMU, PCI or
VFIO devices.

Instead, for memory and MMIO resources, LC provides Caretaker-specific
LUO retrieval handlers that expose a dma-buf exporter interface. In a
read-only KHO kernel, retrieving a preserved memory or BAR object does
not reconstruct the original file; it returns a dma-buf whose exporter
maps those guest physical ranges in PFN mode.

- Guest RAM (guest_memfd / memfd). The preserved guest memory physical
  extents are recorded in the unchanged KHO tree. LC reads them through
  KHO and exports them as a PFN-mode dma-buf with cacheable write-back
  (WB) PAT tracking and huge-page alignment, so that LC's VMM and KVM
  can map guest memory into KVM memslots and TDP/EPT/Stage-2.
- PCI device MMIO BARs. Preserved VFIO PCI BAR physical ranges are
  exported through the same dma-buf exporter interface with uncached
  MMIO mappings. The LC VMM and KVM can expose live pass-through device
  BARs to the guest without any PCI, VFIO or IOMMU drivers or device
  access in LC.
- Other guest-required physical regions. Any additional preserved
  physical range the guest requires, for example special device or
  firmware regions or shared-transport regions, plugs into the exact
  same dma-buf exporter abstraction: a list of physical extents and a
  cacheability attribute.

The exporter is deliberately narrow. Its dma-bufs can be mapped with
mmap() and bound to KVM; they cannot be attached for DMA, because LC has
no device that could do DMA. A dma-buf can only be obtained with
LIVEUPDATE_SESSION_RETRIEVE_FD from a session that MO1 preserved, so LC
userspace cannot name arbitrary physical memory.

 +-----------------------------------------------------------------------+
 | MO1: lifecycle owner                                                  |
 |   guest_memfd folios, VFIO BARs, pi_desc pages, vcpufd records        |
 |   LIVEUPDATE_SESSION_PRESERVE_FD, then LIVEUPDATE_SESSION_FREEZE      |
 +-----------------------------------+-----------------------------------+
                                     | serialized once, by MO1
                                     v
 +-----------------------------------------------------------------------+
 | KHO FDT + LUO session metadata: unchanged until MO2 finishes          |
 +----------------+----------------------------------------+-------------+
                  | read-only                              | read-write
                  | (kho_is_ro())                          | (after kexec)
                  v                                        v
 +---------------------------------------+   +---------------------------+
 | LC: borrower                          |   | MO2: lifecycle owner      |
 | LUO RO retrieve (FD resources):       |   | LUO retrieve              |
 |  guest_memfd : dma-buf WB, 1G/2M/4K   |   | restore folios            |
 |  PCI BARs    : dma-buf UC (MMIO)      |   | adopt PCI, VFIO, IOMMU,   |
 |  other ranges: same dma-buf exporter  |   | IRTEs and pi_desc         |
 |  vcpu/pi_desc: borrowed, SN on exit   |   | LIVEUPDATE_SESSION_FINISH |
 | mmap -> KVM memslot -> local TDP      |   | sweeps and frees          |
 | no struct page, no refcount, no free  |   |                           |
 +-------------------+-------------------+   +-------------^-------------+
                     | evacuate: zap, unmap, close         |
                     | dma-bufs; vcpufd written in place   |
                     +-------------------------------------+

Why this design works so cleanly:

- LC never mutates, reallocates or re-serializes the KHO FDT. MO2 finds
  exactly what MO1 wrote.
- The Caretaker-specific mapping handlers sit behind a dedicated dma-buf
  exporter boundary. Non-owning PFN-mode behavior is not hidden inside
  generic memory subsystems, and guest_memfd, VFIO and mm keep a single,
  owning mode.
- Guests resume in LC with full guest memory and BAR MMIO access, while
  MO1 -> KHO -> MO2 keeps unbroken ownership of PCI, VFIO and IOMMU
  state.
- Even for terabyte-scale VMs, LC maps borrowed PFNs without allocating
  vmemmap struct page arrays for host or guest memory. This is what
  keeps LC's memory footprint small and independent of guest RAM size.

4.3 Pass-through DMA and the IOMMU
----------------------------------

MO1 preserves PCI devices, VFIO cdev state, IOMMU/iommufd page tables
and Interrupt Remapping Table Entries (IRTEs) directly across kexec to
MO2. Devices are not reset and bus mastering stays enabled. The IOMMU
keeps translating with the preserved page tables the whole time.

Active DMA therefore continues uninterrupted directly to and from the
preserved guest_memfd physical pages across the entire live update. LC
plays no part in it: guest RAM does not move and is not remapped, so
there is nothing for LC to do and LC has no means to do it.

4.4 Device interrupts
---------------------

Direct device-to-vCPU interrupt delivery (Intel VT-d Posted Interrupts,
AMD AVIC and ARM64 GICv4) lets pass-through devices inject interrupts
straight into a guest vCPU without host intervention. MO1 preserves each
vCPU's posted-interrupt backing page (such as the Posted Interrupt
Descriptor, pi_desc, on Intel or the AVIC backing page on AMD) via LUO
while leaving IOMMU interrupt-remapping tables frozen across the live
update. Because those frozen tables already point to that physical page,
LC borrows it directly without touching the IOMMU, and MO2 adopts the
same page when the VM returns.

Before vCPUs leave either MO1 or LC, KVM suppresses notifications so
devices keep posting pending bits into the preserved page without
notifying an in-transit pCPU; on the first vCPU load in the destination
kernel, KVM updates the destination pCPU, re-enables notifications and
delivers any accumulated interrupts without loss. Halted vCPUs still
wake when a device posts to them through KVM's wakeup path, and once LC
evacuates a vCPU it detaches from the borrowed page so MO2 finds its
physical address intact.

Non-posted vectors (such as legacy interrupts that require a host
handler) are not serviced by LC; standard VFIO Live Update holds them at
the device across kexec and replays them once MO2 resumes.
Platform-specific details such as AMD AVIC halted-vCPU wakeups remain
open design items.

4.5 Control-plane hardware operations
-------------------------------------

LC services the data plane. It cannot perform control-plane hardware
accesses: PCI config-space writes, FLR or reset, MSI-X vector
reconfiguration, host-backed storage or network I/O, and host-managed
guest memory allocation (page faults on unpopulated or overcommitted
memory).

- Config space, reset, vector reconfiguration. These are paused or
  deferred until MO2 reattaches. Reads are answered from the virtual
  config-space snapshot that travels with the VMM device state. A write
  that needs the hardware is either latched and replayed by MO2 (an
  MSI-X retarget, for instance, where the old route keeps working
  meanwhile) or it blocks the issuing vCPU until MO2 has reattached.
- Host-backed storage and network. Emulated devices whose backend lives
  in the host cannot make progress in LC. Their queues are not serviced
  during the gap, which is absorbed by guest network and storage
  retries, and requests complete once MO2 has resumed the VM. A VM whose
  I/O must not pause should use pass-through devices for that I/O.
- Guest page faults and unpopulated memory. Because LC has no access to
  host memory management, it cannot allocate, swap in or populate
  missing guest pages during the gap. For overcommitted or not fully
  pre-populated VMs, a vCPU faulting on an unmapped guest page waits
  until MO2 resumes the VM and resolves the fault, unless a memory
  backing that supports page-fault handling inside LC is introduced.

5. End-to-End Lifecycle
=======================

The lifecycle is MO1 -> LC1..LCn -> MO2. The flow below shows each
phase, separating what runs inside a blackout from what does not.

 +-----------------------------------------------------------------------+
 | Phase 1: Prepare                                   Guest: RUNNING MO1 |
 |-----------------------------------+-----------------------------------|
 |   MO1 runs the VM, boots LC on one pCPU,                              |
 |   and preserves & freezes memory, devices and VM state in LUO.        |
 +-----------------------------------+-----------------------------------+
                                     |
                                     v
 +=======================================================================+
 | Phase 2: Blackout 1, Hop (MO1 -> LC, < 50 ms)      Guest: PAUSED      |
 |-----------------------------------+-----------------------------------|
 |   MO1 pauses VM & LUO-preserves pCPUs assigned to the guest --->      |
 |   LC LUO-retrieves pCPUs & VM state in parallel and resumes the VM.   |
 +===================================+===================================+
                                     |
                                     v
 +-----------------------------------+-----------------------------------+
 | Phase 3: Management Gap                            Guest: RUNNING LC  |
 |-----------------------------------+-----------------------------------|
 | MO1 -> kexec -> MO2                                                   |
 | MO2 boots and adopts preserved                                        |
 | PCI, VFIO, IOMMU and IRTE state                                       |
 +-----------------------------------+-----------------------------------+
                                     |
                                     v
 +=======================================================================+
 | Phase 4: Blackout 2, Hop (LC -> MO2, < 50 ms)      Guest: PAUSED      |
 |-----------------------------------+-----------------------------------|
 |   LC pauses VM & LUO-releases VM state & pCPUs --->                   |
 |   MO2 LUO-retrieves pCPUs & VM state in parallel and resumes the VM.  |
 +===================================+===================================+
                                     |
                                     v
 +-----------------------------------+-----------------------------------+
 | Phase 5: Teardown                                  Guest: RUNNING MO2 |
 |-----------------------------------+-----------------------------------|
 |   LC shuts down; MO2 reclaims LC's boot pCPU, finishes LUO sessions   |
 |   and frees LC's private RAM.                                         |
 +-----------------------------------------------------------------------+

5.1 Phase 1: Prepare
--------------------

Before the live update begins, MO1 owns all hardware, memory, CPUs and
running VMs with nothing preserved. During Phase 1, preparation and LC
boot run while the VM continues executing in MO1:

- MO1 allocates LC's private RAM, loads vmlinux_caretaker and boot
  parameters into this memory, and LUO preserves one boot pCPU and this
  memory. Freezing that session jumps the boot pCPU directly into LC.
- MO1 preserves guest_memfd, vmfd, PCI/VFIO/IOMMU/IRTE state and VFIO
  BAR descriptors in LUO sessions and freezes them with
  LIVEUPDATE_SESSION_FREEZE [15] (commit flag). Freeze fixes the folio
  set and device configuration without stopping the guest or its DMA.
  Devices posting interrupts to a vCPU are deferred to Phase 2 so they
  sit after that vCPU in the same session.
- Once committed sessions appear in the outgoing KHO tree, LC boots,
  starts /init, retrieves the fds, installs memslots, then signals
  ready.

5.2 Phase 2: Blackout 1, MO1 -> LC Hop
--------------------------------------

Blackout 1 begins when the first vCPU leaves guest mode and ends when
the last vCPU re-enters guest mode in LC:

- MO1 pauses the vCPUs, preserves vcpufd state (with pi_desc references)
  in parallel, preserves devices posting to those vCPUs in the same
  committed LUO session, and sends remaining VMM emulated-device state
  over userspace communication channel.
- MO1 offlines and LUO-preserves the guest pCPUs in a parallel batch
  (parking them in 64-bit mode via cpu_preserve).
- LC retrieves any remaining dma-buf fds, restores vcpufd state in
  parallel into its pre-created fds, and LUO-retrieves the guest pCPUs
  in parallel via direct 64-bit wakeup.
- LC unparks the pre-spawned vCPU threads and resumes the VM.

5.3 Phase 3: Management Gap, host live update
---------------------------------------------

MO1 keeps only its housekeeping CPU(s) and executes kexec into MO2 while
LC1..LCn keep running their VMs. MO2 boots as it would boot normally
during live update, skips preserved pCPUs in smp_init(), initializes
host devices, and adopts the preserved PCI/VFIO/IOMMU/IRTE state without
resetting active pass-through devices. The duration of this phase does
not affect guest execution; it only bounds how long the control-plane
limits of Section 4.5 apply.

5.4 Phase 4: Blackout 2, LC -> MO2 Hop
--------------------------------------

MO2 retrieves the preserved LUO, then signals LC to evacuate:

- LC pauses the vCPUs and writes updated vcpufd state in place into the
  pre-allocated KHO buffers in parallel.
- LC suppresses and detaches from posted-interrupt descriptors, writes
  the VMM device snapshot to userspace, unmaps dma-bufs, and
  batch-offlines the guest pCPUs back into cpu_preserve.
- MO2 finishes the CPU preservation sessions to reclaim and online the
  guest pCPUs in parallel by retrieving them from LUO, retrieves the
  updated vcpufd state, restores guest_memfd, VFIO and VMM state, adopts
  posted interrupts, and resumes the VM.

5.5 Phase 5: LC teardown and reclamation
----------------------------------------

LC shuts down on its boot pCPU. MO2 reclaims that boot pCPU with
LIVEUPDATE_SESSION_FINISH, finishes and sweeps the remaining LUO
sessions, and frees LC's private RAM.

5.6 Failure, cancellation and rollback
--------------------------------------

- Pre-kexec abort. If LC fails to boot, a handoff step fails, or the
  live update is cancelled, MO1 remains intact and takes the VM back
  (via the Phase 4 sequence if already running in LC, or by unpreserving
  directly if it never left).
- LC panic or oops. LC runs with panic_on_oops; the blast radius is
  limited to the VM(s) inside that LC while MO stays isolated. MO
  detects failure, resets the dead VM's pass-through devices first so
  active DMA stops, then resets and re-onlines the pCPUs, finishes the
  sessions and frees LC memory.
- MO2 unable to reclaim a VM. LC does not depend on MO2 being healthy,
  so the VM keeps running in LC while the control plane retries or
  decides how to recover.

6. Upstream Landing Strategy
============================

6.1 Phased, incremental landing
-------------------------------

Upstream work is split into manageable, independently reviewable patch
series, each delivering value on its own.

First, complete baseline pause-and-resume Live Update (KHO, LUO,
guest_memfd, PCI, VFIO and IOMMU). On its own, this lets a VM with
pass-through devices survive a host kexec with a blackout of a few
seconds; most of these series are already merged or under upstream
review.

Second, layer in the caretaker primitives: kho=ro, LUO RO mode, unified
dma-buf exporter mappings, cpu_preserve, vcpufd, interrupt preservation,
and parallel CPU hotplug and vCPU restore optimizations, reducing the
blackout from seconds to under 50 ms. Several of these improvements are
independently useful: batched CPU hotplug benefits any large machine,
vcpufd preservation enables Live Update for CoCo VMs, and provide the
foundation a future bare-metal Caretaker would need.

6.2 Status as of December 2026
------------------------------

The three tables below give the state of every series. References are in
Section 8.

Tier 1: already merged upstream
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

 +------+------------------------------------+--------------------+------+
 | Area | Series                             | Status             | Ref  |
 +------+------------------------------------+--------------------+------+
 | KHO  | KHO core                           | Available in 6.16  | [4]  |
 | KHO  | Stateless KHO                      | Available in 7.0   | [5]  |
 | KHO  | KHO kexec history tracking         | Available in 7.1   | [6]  |
 |      | (metadata chain)                   |                    |      |
 | KHO  | KHO rename "scratch" to "bootmem"  | Available in 7.4   | [7]  |
 | KHO  | KHO binary search for candidate    | Available in 7.4   | [8]  |
 |      | memblock regions                   |                    |      |
 | LUO  | LUO core                           | Available in 6.19  | [9]  |
 | PCI  | PCI core Live Update base          | Targets 7.5, Merg. | [10] |
 |      |                                    | in liveupdate-next |      |
 +------+------------------------------------+--------------------+------+

Tier 2: currently under review on the mailing lists
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

 +-----------+--------------------------------------+------------+-------+
 | Area      | Series                               | Version    | Ref   |
 +-----------+--------------------------------------+------------+-------+
 | KHO       | KHO read-only mode                   | v2         | [11]  |
 | KHO       | KHO map                              | RFC        | [12]  |
 | KHO       | KHO high-order page preservation     | v4         | [13]  |
 | KHO       | KHO deferred struct page init        | v9         | [14]  |
 |           | (speeds up MO2 boot)                 |            |       |
 | LUO       | LUO early session freeze             | v5         | [15]  |
 |           | (LIVEUPDATE_SESSION_FREEZE)          |            |       |
 | LUO       | LUO feature flags for ABI            | v4         | [16]  |
 |           | compatibility                        |            |       |
 | LUO       | LUO                                  | RFC        | [17]  |
 |           | LIVEUPDATE_SESSION_RETRIEVE_INTO_FD  |            |       |
 | LUO       | LUO freeze mappings (AS_FROZEN)      | v1         | [18]  |
 | LUO       | LUO file handler dependency level    | RFC        | [19]  |
 | LUO       | LUO remove session and file limits   | v7         | [20]  |
 | KVM       | KVM guest_memfd preservation         | v4         | [21]  |
 | PCI       | PCI pci_saved_state rework (index    | v2         | [22]  |
 |           | saved capability state by            |            |       |
 |           | config-space offset)                 |            |       |
 | PCI       | PCI BAR and bridge window            | v1         | [23]  |
 |           | preservation                         |            |       |
 | VFIO      | VFIO cdev (vfio-pci) Live Update     | v6; v7 WIP | [24]  |
 |           | base                                 |            |       |
 | VFIO      | VFIO selftests: P2P DMA              | RFC        | [25]  |
 | IOMMU     | IOMMU core and Intel VT-d Live       | v7; v8 WIP | [26]  |
 |           | Update (v8 decouples VFIO dep.)      |            |       |
 | IOMMU     | IOMMU AMD-Vi support                 | RFC        | [27]  |
 | IOMMU     | IOMMU ARM SMMUv3 support             | RFC v1     | [28]  |
 | CPU       | CPU hotplug single-CPU optimizations | v2         | [32]  |
 |           | (WBINVD, MTRR, CMCI, sched/vmstat)   |            |       |
 | Reference | Orphaned VMs RFCv1 (KVM Caretaker    | RFC        | [2]   |
 |           | PoC; superseded, for reference)      |            |       |
 +-----------+--------------------------------------+------------+-------+

Tier 3: yet to be sent out upstream (prototyped / in development)
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

 +------+----------------------------------------------------------------+
 | ID   | Series and scope                                               |
 +------+----------------------------------------------------------------+
 | T3.1 | LUO read-only mode and parallel per-file preserve/retrieve     |
 |      |   per-file luo_file->mutex concurrency, preserve/retrieve user |
 |      |   arguments and retryable retrieval                            |
 +------+----------------------------------------------------------------+
 | T3.2 | Unified LC PFN-mode dma-buf exporter mappings                  |
 |      |   Caretaker-specific read-only LUO retrieval handlers          |
 |      |   exporting preserved guest_memfd RAM, VFIO PCI BARs and other |
 |      |   guest physical regions as PFN-mode dma-bufs without changing |
 |      |   the KHO tree; plus KVM PFN-mode dma-buf mapping support with |
 |      |   WB huge-page attributes                                      |
 +------+----------------------------------------------------------------+
 | T3.3 | Physical CPU preservation standalone series                    |
 |      |   Decoupled from RFCv1's KVM Caretaker: core, x86_64 and       |
 |      |   arm64; build-time modpost/objtool runtime-isolation checks;  |
 |      |   64-bit workload launch through liveupdate_cpu_preserve_arg;  |
 |      |   read-only KHO CPU retrieval and re-park for LC               |
 +------+----------------------------------------------------------------+
 | T3.4 | Multi-threaded / parallel CPU hotplug                          |
 |      | (cpuhp_{offline,online}_mask())                                |
 |      |   Concurrent AP hotplug kthreads; coalesced stop_machine,      |
 |      |   synchronize_rcu(), sched_domain, workqueue and vmstat        |
 |      |   rebuilds; offline CPU pre-warming; deferred non-critical     |
 |      |   sysfs churn                                                  |
 +------+----------------------------------------------------------------+
 | T3.5 | KVM vmfd and vcpufd LUO preservation (standalone, RO,          |
 |      | parallel)                                                      |
 |      |   Decoupled from RFCv1's KVM Caretaker: core, x86_64 and       |
 |      |   arm64; .retrieve_ro and in-place .preserve_ro; pre-created   |
 |      |   vcpufd in-place restore; skipping redundant CPUID and O(N^2) |
 |      |   LAPIC map rebuilds; multi-threaded per-vCPU save/restore     |
 +------+----------------------------------------------------------------+
 | T3.6 | Interrupt preservation and posted interrupts across MO1 -> LC  |
 |      | -> MO2                                                         |
 |      |   IOMMU interrupt-remapping preservation and in-place adoption |
 |      |   (Intel VT-d, AMD); frozen irq_domain routing and MSI-X PBA   |
 |      |   masking / spurious-IRQ fallback; borrowed pi_desc / AVIC     |
 |      |   backing pages in LC with halted-vCPU wakeup and SN on        |
 |      |   evacuation                                                   |
 +------+----------------------------------------------------------------+
 | T3.7 | VFIO live-device preservation and BAR dma-buf preservation     |
 |      |   Keep bus mastering and DMA active without reset at freeze;   |
 |      |   preserve PCI config state, resizable BARs, SR-IOV PF/VF and  |
 |      |   iommufd domains (ATS, PASID); VFIO BAR dma-buf handler for   |
 |      |   P2P and LC exposure                                          |
 +------+----------------------------------------------------------------+

6.3 Dependency graph and landing order
--------------------------------------

 TIER 1: merged upstream (foundations)
 +-----------------------------------------------------------------------+
 | KHO  core 6.16, stateless 7.0, kexec history 7.1,                     |
 |      bootmem rename 7.4, memblock binary search 7.4                   |
 | LUO  core 6.19; FLB fixes, selftests library, vmtest infra 7.3        |
 | DEV  VFIO selftests 6.18, IGB driver 7.3;                             |
 |      PCI core Live Update base v10 (in liveupdate-next)               |
 +-----------------------------------+-----------------------------------+
                                     |
                                     v
 TIER 2: under review on the mailing lists
 +-----------------------------------------------------------------------+
 | KHO  read-only mode v2, KHO map RFC, high-order pages v4,             |
 |      deferred struct page init v9                                     |
 | LUO  early freeze v5, feature flags v4, RETRIEVE_INTO_FD RFC,         |
 |      AS_FROZEN v1, handler dependency level RFC, no limits v7         |
 | KVM  guest_memfd preservation v4                                      |
 | CPU  single-CPU hotplug optimizations v2                              |
 | DEV  pci_saved_state v2, BARs + bridge windows v1, VFIO cdev v6,      |
 |      P2P selftests RFC, IOMMU VT-d v7, AMD-Vi RFC, SMMUv3 RFC v1      |
 | REF  Orphaned VMs RFCv1 (KVM Caretaker PoC), superseded               |
 +-----------------------------------+-----------------------------------+
                                     |
                                     v
 TIER 3: yet to be sent (LC primitives: seconds -> < 50 ms)
 +-----------------------------------------------------------------------+
 | series, in landing order                 needs                        |
 |                                                                       |
 | T3.1 LUO RO mode, parallel per-file  <-- KHO RO v2, early freeze v5,  |
 |      preserve/retrieve                   no limits v7                 |
 | T3.4 parallel CPU hotplug            <-- single-CPU hotplug v2        |
 | T3.3 cpu_preserve standalone         <-- T3.1, T3.4, KHO RO v2        |
 | T3.5 KVM vmfd + vcpufd, RO mode,     <-- T3.1, guest_memfd v4,        |
 |      fast parallel restore               RETRIEVE_INTO_FD RFC         |
 | T3.7 VFIO live device, BAR dma-buf   <-- VFIO cdev v6, PCI BARs v1,   |
 |      preservation                        pci_saved_state v2, IOMMU v7 |
 | T3.6 interrupt preservation,         <-- T3.5, T3.7, IOMMU VT-d v7,   |
 |      posted interrupts                   AMD-Vi RFC, SMMUv3 RFC v1    |
 | T3.2 unified LC PFN-mode dma-buf     <-- T3.1, T3.7, guest_memfd v4,  |
 |      exporter, KVM mapping               high-order pages v4          |
 +-----------------------------------------------------------------------+

7. Summary and Request for Comments
===================================

The Linux Caretaker keeps the goal of the Orphaned VM work and changes
the means. A second copy of Linux, with unmodified KVM, services the
guest while the host kernel is replaced. It boots outside blackout with
a small private RAM footprint, owns no hardware, and takes over and
gives back a VM in under 50 ms per hop. The kernel work reduces to a set
of small primitives that are mostly useful by themselves.

We would like feedback on the direction in particular on these points:

1. KHO and LUO. Is a read-only consumer mode the right shape, and how
   should the FDT address reach LC?
2. dma-buf and KVM. Is a PFN-mode, mmap-only dma-buf exporter the right
   boundary for borrowed guest RAM and BARs, and should KVM bind
   memslots to it directly?
3. x86 and CPU hotplug. The batched hotplug interface, and direct 64-bit
   wakeup and ACPI-free CPU topology discovery via cpu_preserve.
4. KVM and IOMMU. Borrowing pi_desc in a kernel without an IOMMU driver,
   and what to do for AVIC.
5. arm64 and confidential computing. What LC needs to look like there,
   any gotchas?

The KVM Caretaker is parked, not withdrawn. If a smaller TCB turns out
to matter more than generality for some users, the shared lower layers
keep that route open.

8. References
=============

[1] Initial design proposal (Apr 2026), "[RFC] proposal: KVM: Orphaned
    VMs: The Caretaker approach for Live Update"
    https://lore.kernel.org/all/afEwWZksU0Fw61oT@plex/

[2] RFCv1 PoC series (Sep 2026), "[RFC PATCH 00/46] Orphaned Virtual
    Machines"
    https://lore.kernel.org/all/20260920193650.3373435-1-pasha.tatashin@soleen.com/
    (kexec archive: https://lore.kernel.org/kexec/20260920193650.3373435-1-pasha.tatashin@soleen.com/)

[3] LPC'26 KVM Microconference (Oct 2026), "In-Kernel Caretaker for
    Orphaned VMs"
    https://lpc.events/event/20/contributions/2553/

[4] KHO core (6.16)
    https://lore.kernel.org/lkml/20250501225425.635167-1-changyuanl@google.com/

[5] Stateless KHO (7.0)
    https://lore.kernel.org/all/20260206021428.3386442-1-jasonmiu@google.com/

[6] KHO kexec history tracking, metadata chain (7.1)
    https://lore.kernel.org/all/20260316-kho-v9-0-ed6dcd951988@debian.org/

[7] KHO rename "scratch" to "bootmem" (7.4)
    https://lore.kernel.org/kexec/20260922041321.233986-1-pratyush@kernel.org/

[8] KHO binary search for candidate memblock regions (7.4)
    https://lore.kernel.org/kexec/20261008190828.3221718-1-tarunsahu@google.com/

[9] LUO core (6.19)
    https://lore.kernel.org/all/20251125165850.3389713-1-pasha.tatashin@soleen.com/

[10] PCI core Live Update base, v10 (merged into liveupdate-next)
     https://lore.kernel.org/kexec/20261013162529.1928093-1-dmatlack@google.com/

[11] KHO read-only mode, v2
     https://lore.kernel.org/kexec/20261025174017.3870481-1-pasha.tatashin@soleen.com/

[12] KHO map, RFC
     https://lore.kernel.org/kexec/20261116134013.1636689-1-pratyush@kernel.org/

[13] KHO high-order page preservation, v4
     https://lore.kernel.org/kexec/20260803113944.3694290-1-praan@google.com/

[14] KHO deferred struct page init, v9
     https://lore.kernel.org/all/20260423122538.140993-1-mclapinski@google.com/

[15] LUO early session freeze (LIVEUPDATE_SESSION_FREEZE), v5
     https://lore.kernel.org/kexec/20261105050053.3063001-1-pasha.tatashin@soleen.com/

[16] LUO feature flags for ABI compatibility, v4
     https://lore.kernel.org/kexec/20261110050202.529473-1-tarunsahu@google.com/

[17] LUO LIVEUPDATE_SESSION_RETRIEVE_INTO_FD, RFC
     https://lore.kernel.org/kexec/20260901180713.4185641-1-dmatlack@google.com/

[18] LUO freeze mappings (AS_FROZEN), v1
     https://lore.kernel.org/kexec/20261027173031.763213-1-pratyush@kernel.org/

[19] LUO file handler dependency level, RFC
     https://lore.kernel.org/kexec/20261001005734.1033516-1-skhawaja@google.com/

[20] LUO remove session and file limits, v7
     https://lore.kernel.org/all/20260603154402.468928-1-pasha.tatashin@soleen.com/

[21] KVM guest_memfd preservation, v4
     https://lore.kernel.org/kexec/20260728121138.1103610-1-tarunsahu@google.com/

[22] PCI pci_saved_state rework, v2
     https://lore.kernel.org/linux-pci/20261106004218.604799-1-dmatlack@google.com/

[23] PCI BAR and bridge window preservation, v1
     https://lore.kernel.org/kexec/20261019213054.3157159-1-dmatlack@google.com/

[24] VFIO cdev (vfio-pci) Live Update base, v6
     https://lore.kernel.org/kexec/20261102153656.1431701-1-vipinsh@google.com/

[25] VFIO selftests: P2P DMA, RFC
     https://lore.kernel.org/kvm/20261111192411.4133780-1-dmatlack@google.com/

[26] IOMMU core and Intel VT-d Live Update, v7
     https://lore.kernel.org/kvm/20261110040828.1774343-1-skhawaja@google.com/

[27] IOMMU AMD-Vi support, RFC
     https://lore.kernel.org/kexec/20261005064018.1558-1-Ankit.Soni@amd.com/

[28] IOMMU ARM SMMUv3 support, RFC v1
     https://lore.kernel.org/kexec/20260929071950.2710070-1-praan@google.com/

[29] LPC'18 Performance and Scalability Microconference (Nov 2018),
     "Seamlessly update hypervising kernel"
     https://lpc.events/event/2/contributions/154/

[30] LPC'21 Performance and Scalability Microconference (Sep 2021),
     "Preserving state for fast hypervisor update"
     https://lpc.events/event/11/contributions/1078/

[31] LPC'26 KVM Microconference (Oct 2026), "Orphaned VMs: Which VM
     Exits can we handle?"
     https://lpc.events/event/20/contributions/2554/

[32] CPU hotplug single-CPU optimizations, v2
     https://lore.kernel.org/all/20261019011446.834487-1-pasha.tatashin@soleen.com/

Thanks,
Pasha
