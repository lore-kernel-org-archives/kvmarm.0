Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272156;
	b=CYTdEie2mGy8IVwMWDHJahPna/TGVAH/0w8/sI3p6pGanx/PAXi5bcYKGMp4qtyRIKg2
	 ZQcuPoVs8WwEIOaoPO6RHf5Z6GnFUnDoEv/VX169vqW1DVX0ic7r5egg8okJffBbIcwzr
	 PjIDgixNprSgWfqDXkYyJVS9O3JNHwfhoCDibWV/6aUIHizrJyJCYFvtLhu0fGK8xbYIj
	 gguQutuAiqhWFK5sVj7FvFGxjiIb5s7A6tPyaz+jEadV7/BLpna5Q4Zn7fHdjOjqrFRRk
	 Zdx/gWyHjg/e8h9CBuNKPVcxyO/cywFlesEQToCntyCsA1N2xkvVM/8L1WGXKhndZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272156;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=S0kwkxpeuqL7zh6FgH49mQpo7nkTNC6i8+cWCCXN094=;
	b=XW7qKHp3B42z0tiw7FvhpRLwDeIKyZ7WHflJpAKPeWkHW9FHqqVtW9y/KEleOi+POD/E
	 bzUF3Sa00pkj/MuvXhw+568tBR+TrXNLWL/LUlczGkoKbvqVlH/avLoUM7Hqn6UBwy+xe
	 sfdr6bCVKvw15j1YTYDCgV+VAN6QvFl6C1Twp5osTKQ7lEG6VML0nHXLEE1EWOz91h0+f
	 9vzLfi1rDszd72EM+IyV4454abOgH2EUIn30DsoUcBFppbQVFJ12davZ8FvElloXYFV70
	 p6zL2fXo1jutgOytRaQg1tULSvGHp2uvtXdR9ZInfuRRNRzL+C+OTIMXMfpVqRmyCig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=suNX5zBX;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E05606A322
	for <kvmarm@lists.linux.dev>; Sat, 26 Dec 2026 08:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=suNX5zBX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S0kwkxpeuqL7zh6FgH49mQpo7nkTNC6i8+cWCCXN094=;
	b=suNX5zBXLeuo6HceyPaF9zJ6CDd4Dje8FutmJHARdMtoJxI9Yx7Bv9nYcoKtEXjhMcRUH9IMO
	fyhlGtNa/I9gQBnyzrZvI/GlW7YKQ82E3ITncm5nBeYBG8eUDnjT7fn30IiYBGXk7xI77V5NzqF
	iVhNKQySjetyNsAi8wJc4R0=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jxFQq5jkGz1T4Fx;
	Sat, 26 Dec 2026 16:00:51 +0800 (CST)
Received: from kwepemr100010.china.huawei.com (unknown [7.202.195.125])
	by mail.maildlp.com (Postfix) with ESMTPS id D2C1240561;
	Sat, 26 Dec 2026 16:02:25 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr100010.china.huawei.com
 (7.202.195.125) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 26 Dec
 2026 16:02:24 +0800
From: Tian Zheng <zhengtian10@huawei.com>
To: <pbonzini@redhat.com>, <corbet@lwn.net>, <catalin.marinas@arm.com>,
	<will@kernel.org>, <maz@kernel.org>, <oupton@kernel.org>,
	<zhengtian10@huawei.com>
CC: <seanjc@google.com>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<mark.rutland@arm.com>, <fuad.tabba@linux.dev>, <joey.gouly@arm.com>,
	<seiden@linux.ibm.com>, <suzuki.poulose@arm.com>, <yuzenghui@huawei.com>,
	<kvm@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <kvmarm@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linuxarm@huawei.com>, <wangzhou1@hisilicon.com>, <yangjinqian1@huawei.com>,
	<caijian18@h-partners.com>, <chenxuebin4@huawei.com>,
	<tangchengchang@huawei.com>, <liuyonglong@huawei.com>,
	<yezhenyu2@huawei.com>, <yubihong@huawei.com>, <leo.bras@arm.com>
Subject: [PATCH v6 00/13] KVM: arm64: FEAT_HDBSS support for stage-2 dirty tracking
Date: Sat, 26 Dec 2026 16:02:10 +0800
Message-ID: <20261226080223.1666764-1-zhengtian10@huawei.com>
X-Mailer: git-send-email 2.33.0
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemr100010.china.huawei.com (7.202.195.125)

This series implements hardware-assisted stage-2 dirty tracking on
arm64, combining Leonardo Bras' HAFDBS descriptor rework [1] with
the FEAT_HDBSS support built on top of it.

Patches 1-4 are from Leonardo's RFC [1]. The descriptor encoding
moves the stage-2 write permission from S2AP[1] to DBM and reuses
S2AP[1] as the dirty state, and the descriptor encodes three
states.

    RO  (DBM=0, S2AP[1]=0)  read-only, write -> permission fault
    WC  (DBM=1, S2AP[1]=0)  writable-clean, hw promotes on write
    WD  (DBM=1, S2AP[1]=1)  writable-dirty

Without FEAT_HAFDBS there is no clean encoding, and the fault path
installs read-only mappings on dirty-tracked memslots.

    with FEAT_HAFDBS:    PROT_W -> DBM,       PROT_DIRTY -> S2AP[1]
    without:             PROT_W -> S2AP[1],   PROT_DIRTY -> S2AP[1]

The remaining patches implement that support of FEAT_HDBSS.

HDBSS arms automatically with dirty logging. The enable path
allocates the per-vCPU buffers; the disable path sends the stage-2
reload request, and each vCPU flushes and frees its own buffer
while processing it. Every VM exit also flushes the buffer, gated
on the hardware state (HDBSSPROD_EL2) rather than the shared VTCR.

The buffer size follows the dirty-tracking mode. Dirty-bitmap mode
sets it through KVM_CAP_ARM_HDBSS_BUFFER_SIZE; dirty-ring mode
computes it automatically from the ring.

The hardware dirty mode is armed only while dirty logging is
active, on a VHE, non-nested VM.

Comments welcome, especially on:

  - starting the producer at an offset so rings smaller than the
    4KB buffer minimum keep hardware tracking (patch 9),
  - each vCPU freeing its own buffer while processing the stage-2
    reload request (patch 10),
  - the exit-path flush reading HDBSSPROD_EL2 instead of the shared
    VTCR, so a concurrent disable cannot skip entries (patch 7),
  - HDBSS staying off for nested guests while HAFDBS is not, as the
    nested paths are unaudited and only tested on non-nested
    guests (patch 10).


Changes since v5 [3]:

- Select the stage-2 write bit per FEAT_HAFDBS, keeping the legacy
  encoding on hosts without it.
- Arm the hardware dirty mode only while dirty logging is active;
  HAFDBS kept on outside it was measured to cost more than it saves.
- Allocate the buffers lazily at the first dirty-logging enable.
- Free each buffer in the RELOAD handler, after the vCPU's own drain.
- Gate the flush on the hardware state instead of the VTCR mode bit.
- Derive the ring-mode buffer size dynamically as half the ring,
  replacing the PAGE_SIZE pinning and the cross-arch hook.
- Offset the producer index (HDBSSPROD_EL2.INDEX) on small rings,
  where the reserved half is below the 4KB minimum buffer.
- Relax the buffer-size ioctl (settable while HDBSS is off) and add
  a selftest.
- Drop the folio harvest, already covered by speculative marking.


Changes since v4 [4]:

- Rebased onto Leonardo's descriptor rework [1]: write permission
  moves to DBM, S2AP[1] becomes the pure dirty state. Replaces v4's
  auto-DBM patch and drops the eager-splitting dependency, as the
  walker clears DBM on blocks so lazy splitting keeps working.
- Buffer lifetime tied to the vCPU: allocated at creation, freed at
  destruction, registers programmed on ownership. Closes the
  use-after-free window on a concurrent mode switch.
- Auto enable/disable replaced by a single derived mode: no illegal
  intermediate VTCR_EL2 state, no locking.
- Flush and HDBSS fault handling split into separate patches, with
  the flush unified at VM exit so that entries pushed to the dirty
  ring are accounted for before the vCPU re-enters the guest.
- New: dirty-ring support and the KVM_CAP_ARM_HDBSS_BUFFER_SIZE
  UAPI with documentation and a selftest.


Changes since v3 [5]:

- Merge sysreg definitions into the FEAT_HDBSS detection patch (was a
  separate patch in v3).
- Split the v3 "Enable HDBSS support and handle HDBSSF events" patch
  into three patches: per-vCPU buffer management, fault handling and
  buffer flush, and auto enable/disable on dirty logging change. This
  implements kernel-managed automatic HDBSS enable/disable.
- Remove the KVM_CAP_ARM_HW_DIRTY_STATE_TRACK ioctl for manual HDBSS
  on/off. HDBSS is now automatically enabled/disabled based on dirty
  logging state via kvm_arch_commit_memory_region().
- Store hdbss_order at VM level (kvm->arch.hdbss_order) instead of
  per-vCPU, since all vCPUs share the same order.


Changes since v2 [6]:

- Remove the ARM64_HDBSS configuration option and ensure this feature
  is only enabled in VHE mode.
- Move HDBSS-related variables to the arch-independent portion of the
  kvm structure.
- Add fault handling for HDBSS including buffer full, external abort,
  and general protection fault (GPF).
- Add support for a 4KB HDBSS buffer size, mapped to the value 0b0000.


Changes since v1 [7]:

- Removed redundant macro definitions and switched to tool-generated.
- Split HDBSS interface and implementation into separate patches.
- Integrate system_supports_hdbss() into ARM feature initialization.
- Refactored HDBSS data structure to store meaningful values instead
  of raw register contents.
- Fixed permission checks when applying DBM bits in page tables to
  prevent potential memory corruption.
- Removed unnecessary dsb instructions.
- Drop the debugging printks.
- Merged the two patches "using ioctl to enable/disable the HDBSS
  feature" and "support to handle the HDBSSF event" into one.


[1] https://lore.kernel.org/all/20260901171558.2674031-1-leo.bras@arm.com/
[2] https://lore.kernel.org/all/as-mH36YSMxAosND@LeoBrasDK/
[3] https://lore.kernel.org/all/20260929103655.85107-1-zhengtian10@huawei.com/
[4] https://lore.kernel.org/all/20260709104026.2612599-1-zhengtian10@huawei.com/
[5] https://lore.kernel.org/all/20260225040421.2683931-1-zhengtian10@huawei.com/
[6] https://lore.kernel.org/all/20251121092342.3393318-1-zhengtian10@huawei.com/
[7] https://lore.kernel.org/all/20250311040321.1460-1-yezhenyu2@huawei.com/

Signed-off-by: Tian Zheng <zhengtian10@huawei.com>

Eillon (3):
  KVM: arm64: Add HDBSS per-vCPU buffer management
  KVM: arm64: Flush the HDBSS buffer on VM exit
  KVM: arm64: Handle HDBSS faults

Leonardo Bras (4):
  KVM: arm64: Add KVM_PGTABLE_PROT_DIRTY
  KVM: arm64: pgtables: Select the write bit by FEAT_HAFDBS
  KVM: arm64: Introduce a dedicated walker for stage2 write-protect
  KVM: arm64: Add KVM_REQ_RELOAD_STAGE2

Tian Zheng (6):
  KVM: arm64: Add support for FEAT_HDBSS
  KVM: arm64: Derive the HDBSS buffer size from the dirty ring
  KVM: arm64: Derive the VM hardware dirty mode from dirty logging
  KVM: arm64: Add HDBSS buffer size ioctl for dirty-bitmap mode
  KVM: arm64: Document HDBSS buffer size ioctl
  KVM: arm64: selftests: Add HDBSS buffer size ioctl interface test

 Documentation/virt/kvm/api.rst                |  25 ++
 arch/arm64/include/asm/cpucaps.h              |   2 +
 arch/arm64/include/asm/cpufeature.h           |   5 +
 arch/arm64/include/asm/esr.h                  |   5 +
 arch/arm64/include/asm/kvm_dirty_bit.h        |  37 +++
 arch/arm64/include/asm/kvm_host.h             |  17 +
 arch/arm64/include/asm/kvm_mmu.h              |   9 +-
 arch/arm64/include/asm/kvm_nested.h           |   9 +-
 arch/arm64/include/asm/kvm_pgtable.h          |  29 +-
 arch/arm64/include/asm/sysreg.h               |   9 +
 arch/arm64/kernel/cpufeature.c                |  12 +
 arch/arm64/kvm/Makefile                       |   1 +
 arch/arm64/kvm/arm.c                          | 111 +++++++
 arch/arm64/kvm/dirty_bit.c                    | 170 ++++++++++
 arch/arm64/kvm/hyp/pgtable.c                  |  40 ++-
 arch/arm64/kvm/hyp/vhe/switch.c               |  17 +
 arch/arm64/kvm/mmu.c                          | 104 +++++-
 arch/arm64/kvm/nested.c                       |   1 +
 arch/arm64/kvm/ptdump.c                       |  27 +-
 arch/arm64/kvm/reset.c                        |   3 +
 arch/arm64/tools/cpucaps                      |   1 +
 include/uapi/linux/kvm.h                      |   1 +
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../testing/selftests/kvm/arm64/hdbss_test.c  | 309 ++++++++++++++++++
 24 files changed, 921 insertions(+), 24 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_dirty_bit.h
 create mode 100644 arch/arm64/kvm/dirty_bit.c
 create mode 100644 tools/testing/selftests/kvm/arm64/hdbss_test.c


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
--
2.33.0

