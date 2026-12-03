Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298763;
	b=VZrOccttMwaTKoJ91Gkpxq57WguWejjssL9uZX0CFcLZkhoVwPrX+ypBWCJz9VBrqh5C
	 wtgEpEvP1bmuGET3Q6ynWv833My/RXp+pwYMh+KkTm6dPNW8y35xv0BNT2fRTY7Tz62Bo
	 YZNJSjVjry3FT+Ichxgsy6QN8c259t9jGGVb8dlXIi9jH6VscJf8PSZmOcV14jtZZrbOe
	 s7qRc2JTZVxzGmre0Djo0vpL8UEc3qecAdtV5GvIvHgdap+pSS1ngZBDhoN6cKoIs745k
	 QZk0E5HG76mt7OAlCzi6GKTO2yWRpvEKWhlpAmwG+YV05LutK+I/InRFWBUrgjvWHNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=d9Q4J3itOggVYzpZt27VwyCkMizyhBxwPsR4act+Fxw=;
	b=DdAqvsnVbrtc2U4KZwHTjck8qYZbX8oIY984M75WgZv9ahMl3XpJCoxpaDznrzB1jzSX
	 XkF+QsCRrRYn+Vn7zon/I5LyCBGpVEKOe/3ZM0wS2RBdbfHC3B/GQoxii1GTBQBVoi+GI
	 C4a02d89mymY5UxdZQk82tLxEEiU6A4Qpu5faXuS81nV02MY5UG46L66TX9j85AuskBxf
	 Dn6CsC1jmS2ceKrtgVA7+zuOG15+skiiUAuBbpARxpsLq9xD3KpUGdUjYi/XVrdYRK8se
	 cNwCTpPYYRs3aVI3K/KufKoeGv/PEmlvMNlq520Wv/Cz2dzgRvA2YoHziM2ilmtsBsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JAB5juBa;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FBD606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FBD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JAB5juBa
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso3196717f8f.2
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298762; x=1796903562; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9Q4J3itOggVYzpZt27VwyCkMizyhBxwPsR4act+Fxw=;
        b=JAB5juBayM2sPAeaeZIIe7X0zFyny+cqIAWSyTBzuntYhH6lkzdbjfIGHbikMptaVb
         SpZTlby1tiARkyX8RhysHgGXtZFbSwu2on9G0Oo4YU98f5zN8AOIu1CV/d8xc5qsxqyV
         v8/J6MBLIeQYxu6UGb2s4H4c+L3xsLdjtd136q3LoA/B1JO989bWWmTXJwbpiLJLRP5B
         q96fuU0cTNHa/CcS81aCYSnLfVXOjxKIlWr7V5MJKjpcYVxALlyv4lYM0+aaYRPim5Pk
         bV3AfgmSSZ5kw9vZDqbnu/tzqDIk7YfQfVYaWSImBbL9djVzPnMr14UMT1YlhCzAoAUo
         yFrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298762; x=1796903562;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Q4J3itOggVYzpZt27VwyCkMizyhBxwPsR4act+Fxw=;
        b=Is05Wz9eXTmPS6BR9JHVvLmRauJWzY56dn92lpeC/4GRtHj+OmvaLhORQq3olUylUi
         yYRjntxYxQBGbS+weNYfc3JQMjzTnxAVunmXhs7+a2RJbbm55oNCnyr25NRztlzipX9Y
         XI02x5xZ8FzLnout1k9AbeY1pK1UrPRq2loMT5U9TzWdqIjZoRDquU70gkqcM/hDVN3r
         nM7VVNlnSUzX2Yne7gvvAS6E15oizEyYJQn5KmYmqlD1XT8Vk5FGF02XF9CoSgZo8GwA
         ty3dnL1Jm1PhAAD0VB2ym0Ns0jzDHgSrAtlEI/W6e4CK2dRAZsf51AtgFqdQ/PkBUEYh
         STmg==
X-Forwarded-Encrypted: i=1; AL+hErFDY5eK1mdi6Bbia34bCjs6GAUN7HTOyg/S64Jfkf+8OzVaSPPoGsScu9pAcy2zE/OyJ6oMaZw=@lists.linux.dev
X-Gm-Message-State: APuU4Z/qMkBDXviTLD8JSJGNKuFKxba6pAvt5Gh/dwjfZJ7sd3ldaLrF
	t4eaq8TxGsmBgdnXc8guRQA1nkstSnb8si1Vs2V45XFNlzYV677h7YmeLmSlxzLY5LzmZFn77G4
	tw8nAoPfLvpP8OGWJ4+IRHg==
X-Received: from wrf12-n2.prod.google.com ([2002:a05:6000:43cc:20b0:48e:d59:85ff])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2482:b0:4bf:2f54:9818 with SMTP id ffacd0b85a97d-4bf2f5498f1mr46274626f8f.34.1796298761327;
 Thu, 03 Dec 2026 03:52:41 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:45 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-1-vdonnefort@google.com>
Subject: [PATCH v6 00/24] Huge mapping support for protected VMs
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

v6:
  - Replace stage2_map_prefault_idmap() with stage2_create_unlinked(). (Oliver)
  - Fall back to PAGE_SIZE in protected_pkvm_mem_abort() when
    account_locked_vm() fails for a PMD_SIZE mapping. (Sashiko)

v5 (https://lore.kernel.org/all/20261130155710.2371874-1-vdonnefort@google.com/):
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

Vincent Donnefort (24):
  KVM: arm64: Introduce kvm_pgtable_stage2_table_install()
  KVM: arm64: Preserve idmap stage-2 entries on block split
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
 arch/arm64/kvm/hyp/pgtable.c                  | 172 +++--
 arch/arm64/kvm/mmu.c                          | 128 ++--
 arch/arm64/kvm/pkvm.c                         | 237 ++++++-
 arch/arm64/kvm/trace_pkvm.h                   |   4 +-
 18 files changed, 1108 insertions(+), 434 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.911.g883d8bcb20-goog

