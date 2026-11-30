Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054248;
	b=UkmWfKQJzlC0REsR2lcgTVIiaf0geuTjse+3MU+eTk9z/v9fEKeKhnkunCuF5JVptApB
	 BEfPyhV25CbNtC9AjZ1xi0nSHIvuA8NllnJte/sUMtuNsi1X7eVlDx+kt+YZep0XFbzih
	 VFFrx6ueG8ujEhfTvM3QauC+p2YM39lmYGZDd2WzNIVgmoni0nTV+2gWdMyIEy0jgRddz
	 RULn1sIydJtEOeNYA0oeLgCe5dlEwbBpbVWjkTO0IMaBfms9wC+SSs2Csz0dgkSNJ81sY
	 eYtfDSyOdd6sGkjM8QeBsD8J1a8NFLdes/kEOrVAcihdDDjgMv5Vjl+EqPvwCjOnxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=W2s8Ljca8LmTvlQsIJYAvMyMANBmN06EuNRqvrWrugo=;
	b=evHX1TGp2kIruU+lkmzBn+tn2OQjpTF1ycD5HXPGBPXdOV7RJWkqzrawSb1IF3gEBGDC
	 CCvNV8jg7jUHcHqN/2cKexJ8lEfEeRYR1mVTkkO5y+4HvzbZthBMneG90+NMT3U/fPGtz
	 oJqVkYkLtDH9MbwSy9Nj5Ua2MC0Uc1FthbDZfI+AXzJQt6BfJa5s1RgJtCTdyz/9Pjhkt
	 j86O++qkXc+73dX9z9z7IXx8nxw3MWDmanHaj3utlJGoh+VBKgZOYgVb0tQCL8YtWxzkO
	 S03/Gf8B4S3Ze2cxi2Vj1KKFmScivxC9uQRDaHFwDrO+UNCeMA204WZm2cHU9K8iVwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="AKM/TIRJ";
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68171606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68171606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AKM/TIRJ
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso58792395e9.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054247; x=1796659047; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2s8Ljca8LmTvlQsIJYAvMyMANBmN06EuNRqvrWrugo=;
        b=AKM/TIRJ1ZHrYPylz6oDvpm8knhHWvOFtOD6kMqbCHXaP/KMVHOVLkcd5YmfFtOLIv
         pg/trKwMm9k/p81xf8h9TauGPJoM3e6TYaxfq/HM4cfT5PblBrC+NSpTVWf0nLO9YlUJ
         Y9pNl5kWhWw1nn6sKUeO0mf3lHV5DDIElqQOvPHFEIB/Ar7WRkI6nPWKy8Z2zgfrddIr
         RuAHpBsRUgzDAcVuybwJWRR9hheucXmeORbX9ZG6cE3ZDX0CJAyld38omO6dc1MDojLl
         fWU9/Xq8VYsipJ9Xrjoh3H2F0G+oJlZijuvze+bKqvJmAXVmT8bNARs7FXMeu6MMoOfz
         9+lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054247; x=1796659047;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2s8Ljca8LmTvlQsIJYAvMyMANBmN06EuNRqvrWrugo=;
        b=Rpfp/J620nKvreFtuDpg+kL8sXok4GIEvdKom1bM1uUOC1gUzuUesf1gAHn+8lRYof
         Pu6vYQ7g7PFj0pZaC+ukUMkwTw1lErq2pzKoPmtlKmhw+wpWYaslKrzVIHbSqYxEQOFR
         WGLtPMap1Gddg+eOc5zpr9iWCVrWfvlt0bISxJMyRmXMrAZKBg5ac1FQj8W4Gq6j2du+
         bwdIZXTGt5yG7CalNWUd3DuFdBNSU7ogf6fW5QIhRQb4ZTd47HMu4GhS4Uf7mJOfzdtv
         vhrodCMK+V+nCbgTI21oVsnJb5YRL6h6SL8W8yBUf+yZYphkTuuVfaKqgkliKOVvb7DN
         DDXA==
X-Forwarded-Encrypted: i=1; AL+hErEZ/6CzmJWLdh1oXJroyOCoFtFUdYvW4w/mf9K9yjiSNh+yWVtCpolPCFHn0zn21WHSSnue7CE=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ggfC3KoWwg7q5Ax8TitKnXhL90sFmM6kY7iRL8SgBQMEXCXZE
	XIGz11mmTeCluXk1pV0GjPJ5TB3G9AT24fTfGe3WxjzlJGnEH4O4yzxvfJrkdZTTOkiqV0aLBea
	y2IZWeIiLinSw/5BfwZ6aOA==
X-Received: from wmcn6.prod.google.com ([2002:a05:600c:c0c6:b0:4a2:853:1e95])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a117:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bba5e18d83mr280129095e9.32.1796054246664;
 Mon, 30 Nov 2026 07:57:26 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:44 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-1-vdonnefort@google.com>
Subject: [PATCH v5 00/25] Huge mapping support for protected VMs
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently, pKVM handles stage-2 mappings and ownership tracking strictly
at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
block mappings, thereby enabling Transparent Huge Pages (THP) for
protected guests. hugetlbfs is currently unsupported as it does not
appear as swapbacked.

Summary of changes:

1. Enable host stage-2 block-level annotations:

The host stage-2 being annotated with the GFN of the guest on the
host->guest donation transitions, we allow block-level annotations to
ensure the host stage-2 mapping size matches the guest stage-2.

2. Expand ownership transition HVCs:

Enable the ownership test to work with PMD_SIZE so we can test
transitions supporting more than PAGE_SIZE.

3. Implements the PKVM_HYP_REQ_SPLIT hypervisor request:

Allows the hypervisor to ask the host to split a mapping. This ensures
the guest s2, pkvm_mapping tree and host s2 are always using the same
mapping size.

4. Wires up THP support for protected VMs:

Use a PMD_SIZE mapping for protected VMs whenever
transparent_hugepage_adjust() acknowledge the presence of a huge-mapping
in the VMM stage-1.

Changelog:

v5:
  - Add missing dsb(ishst) to kvm_pgtable_stage2_annotate() (Fuad)
  - Skip ownership selftest with a message when allocation fails (Fuad)
  - Split host_stage2_encode_annotation() and
    host_stage2_decode_gfn_meta() into separate patches (Fuad)
  - Use unpin_user_folio() in __pkvm_pgtable_stage2_split() (Fuad)
  - Align PKVM_HYP_REQ_SPLIT to PMD_SIZE in hyp (Fuad)
  - Various comments and commit message improvements.
  - Rebase on 7.4-rc4

v4 (https://lore.kernel.org/all/20261117174403.58762-1-vdonnefort@google.com/):
  - Pass level instead of size to kvm_pgtable_stage2_table_install(),
    check addr alignment, and fix kernel-doc (Sashiko)
  - Wrap host_stage2_split_gfn_meta() with host_stage2_try() (Sashiko)
  - Drop PKVM_HYP_REQ_SPLIT from pkvm_memunshare_call() (Sashiko)

v3 (https://lore.kernel.org/all/20261102204628.401871-1-vdonnefort@google.com/):
  - Move get_page() in stage2_map_prefault_idmap() from PATCH2 to PATCH1 (Wei-Lin, Mostafa)
  - Set map_data.phys in kvm_pgtable_stage2_annotate() (Sashiko)
  - Propagate -EHWPOISON and -EAGAIN from pkvm_pin_user_pages() to protected_pkvm_mem_abort() (Sashiko)
  - Fall back to PAGE_SIZE when a PMD_SIZE mapping overlaps an existing PAGE_SIZE one (Fuad)
  - Reject !nr_pages in pfn_range_is_valid()
  - Use mmu_invalidate_retry()
  - Rebase on 7.4-rc1

v2 (https://lore.kernel.org/all/20260911135053.146435-1-vdonnefort@google.com/):
  - Reorder patches to make the series bisectable.
  - Check memcache and WARN_ON if stage-2 split fails in __pkvm_host_split_guest()
  - __pkvm_pgtable_stage2_split(): return 0 if the block is already split.
  - kvm_pgtable_stage2_table_install() to let mem_protect handle the stage-2 splitting.
  - Refactor fix_host_ownership() (Wei-Lin)
  - Handle non-linear mappings in fix_host_ownership()
  - Drop _page_ from __pkvm_host_reclaim_page_guest and __pkvm_reclaim_dying_guest_page() (Wei-Lin)
  - Make a separate patch for hyp_poison_range() (Wei-Lin)
  - Use folio_add_pins in __pkvm_pgtable_stage2_split() (Wei-Lin)
  - Hold the mmap_read_lock() for transparent_hugepage_adjust() (Sashiko)
  - Catch 2MiB fault on existing 4KiB fault (Sashiko)
  - Add share/unshare testing of split blocks.
  - Rebased on 7.3-rc2

v1 (https://lore.kernel.org/all/20260803100904.3563942-1-vdonnefort@google.com/)

Keir Fraser (1):
  KVM: arm64: Prefault host stage-2 entries on block split

Vincent Donnefort (24):
  KVM: arm64: Propagate host stage-2 annotated entries on block split
  KVM: arm64: Allow block-level stage-2 annotation
  KVM: arm64: Use block-level annotations when setting up the host
    stage-2
  KVM: arm64: Make pKVM ownership selftest an HVC
  KVM: arm64: Reject zero-sized ranges in pfn_range_is_valid()
  KVM: arm64: Add a range to __pkvm_host_share/unshare_hyp()
  KVM: arm64: Add a range to __pkvm_host_donate_guest()
  KVM: arm64: Add a range to hyp_poison_page()
  KVM: arm64: Add a range to __pkvm_host_reclaim_guest()
  KVM: arm64: Add a range to __pkvm_guest_share_host()
  KVM: arm64: Add a range to __pkvm_guest_unshare_host()
  KVM: arm64: Handle huge mappings in
    __pkvm_host_force_reclaim_page_guest()
  KVM: arm64: Handle huge mappings in __pkvm_vcpu_in_poison_fault()
  KVM: arm64: Add a range to pKVM ownership selftest
  KVM: arm64: Warn on pKVM guest stage-2 block collapse
  KVM: arm64: Add vcpu conduit for pkvm_hyp_req
  KVM: arm64: Introduce kvm_pgtable_stage2_table_install()
  KVM: arm64: Factor out host_stage2_encode_annotation()
  KVM: arm64: Return VM handle from host_stage2_decode_gfn_meta()
  KVM: arm64: Add __pkvm_host_split_guest HVC
  KVM: arm64: Extend pKVM page ownership selftests to cover guest block
    split
  KVM: arm64: Add PKVM_HYP_REQ_SPLIT
  KVM: arm64: Raise PKVM_HYP_REQ_SPLIT on guest to host sharing
  KVM: arm64: Stage-2 huge mappings for protected VMs

 arch/arm64/include/asm/kvm_asm.h              |  14 +-
 arch/arm64/include/asm/kvm_hcall.h            |  10 +-
 arch/arm64/include/asm/kvm_host.h             |  31 +
 arch/arm64/include/asm/kvm_pgtable.h          |  13 +
 arch/arm64/include/asm/kvm_pkvm.h             |  35 +-
 arch/arm64/kvm/handle_exit.c                  |   3 +
 arch/arm64/kvm/hyp/include/nvhe/mem_protect.h |  25 +-
 arch/arm64/kvm/hyp/include/nvhe/memory.h      |   5 +
 arch/arm64/kvm/hyp/include/nvhe/pkvm.h        |   6 +-
 arch/arm64/kvm/hyp/nvhe/ffa.c                 |  12 +-
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  43 +-
 arch/arm64/kvm/hyp/nvhe/mem_protect.c         | 598 ++++++++++++------
 arch/arm64/kvm/hyp/nvhe/pkvm.c                |  41 +-
 arch/arm64/kvm/hyp/nvhe/setup.c               | 165 +++--
 arch/arm64/kvm/hyp/pgtable.c                  | 141 ++++-
 arch/arm64/kvm/mmu.c                          | 128 ++--
 arch/arm64/kvm/pkvm.c                         | 237 ++++++-
 arch/arm64/kvm/trace_pkvm.h                   |   4 +-
 18 files changed, 1108 insertions(+), 403 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.839.g22a8290db9-goog

