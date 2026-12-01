Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090011;
	b=uMFUBcDdwzXHD7R1EfQdLQFXl8gAAcEAoTCZq7g7CGIPzzlBtmXd+mfPuNy7FE1mtGva
	 fq2qJoZwBcXAhAiKoVTRFgJyTruvfLM+enmROWEbfxLEY8iqAxH52rYErztbpFEZMrpBZ
	 kaMzZVB2UuIwB89GWPJYBqhE4e7UvVKbzb9gfjxGFc4P0+6tG12ZpFEtjmjlWg9Eti3d5
	 ZxXwAcMU3j1u4/H6XY+cDH2ByIp2joEeUmHvWTJnxUWJ5fSrnogZ/LLlkYRjXSTTzBJ5M
	 j4C1cXzjSeKzdiOrvIkAPYDrEtQ5Rr2jOtu4cRkOxbTMnElMWbO2gJ3VMmRtDLk4YRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=74mHzsQjpQvHo/uiDMwY0xPHBHAF1B2cQmrxhongCEs=;
	b=VzHEULtQKR7ChdGurVn0lR3lmi8baUgSnCFu9L3TBFnNmCnCzzPMOBBwnUscAsP9YhlQ
	 lFEO1WKMWDYM1xOMJEx2BngR7IHDsleKAxtzErkkx3gWAHPDSgm8oNYvA6Xiv7blayOi2
	 P03lnYP2nWOT0oPa8raXtDngaixfhQAWmTItJAmxRGlZzIYkIKQureyn0hgZYX7dU89PY
	 EYFIVVbctD/iOHK0zpviex3cuNnMe9wr1kbz+XaTzDmC1E6GVRt4ZX0QjCwb2+TN4D55o
	 HaH0A7PFr9q2AEtsvi1uAEHJHKF8SFpLgUh9JbbNuhuIBUQ/b+hmsAHZf4m0aT1XFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycx5ZzVU;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44703606A320
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 01:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44703606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycx5ZzVU
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so115014165e9.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 17:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090010; x=1796694810; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=74mHzsQjpQvHo/uiDMwY0xPHBHAF1B2cQmrxhongCEs=;
        b=ycx5ZzVUDyBOIQVFVxvhs2tqSJSr9HqJW6Rvq1wcx9fRCQUm0cFmrv9uM/QTVfRhSy
         Iv3iq3rys4h9t/BTd4/oVCcv+8DDKSiJSc/GHsEXOMNqVaRBjiHgPPyVlgM/pizDgrsp
         tofiTqqBF950VLpABsgNaxHKIrYrMWscmIPFUzWYhKUFYVNmcOCeNV448norCAE1OVie
         rg7YHp20Y3Pl4bJItV9fi7WiSQRmm8p3Vo8liejSyxCnpZ2UYVH0sT4JEF/SYM93nA56
         unuqHOji0+WyrpQBYNYMzkBZOOtJFXT13FLPgfdpGGTgHpWoag+J/alajh4YppksbCcd
         dsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090010; x=1796694810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=74mHzsQjpQvHo/uiDMwY0xPHBHAF1B2cQmrxhongCEs=;
        b=Ohx/ug6tZ36ULZT+TkW0kxxxyjpKFF2egsD1IsKi0Z+uJOaFv9Ky9JDuBQi91QKsAj
         EhC+wHuov32bkt91Zgrp04c+yeBqE+3Z3mqnxanVmfRIG1/+PDpNMNlV3Y5Mr0eKfetv
         2SNZGDcap/kYlPP1jPMrJ7fTx2G5F/D6bl3PsVdEe1+aLvfWClC9gpoHzprU9f4GmSBy
         Txo0whAhA7k/Yuf1o4YQv5JA3O1Unc7PBt/QHZjIvaKQDt8+9CaL8q50atqCUrQZMQfh
         UkinbIXE1nNVy9pHQ9CUA/9c7HIag54nfeIqLirlZA5oYfc7g1qD+RuzTHkKP+uHdSBW
         +CKQ==
X-Forwarded-Encrypted: i=1; AL+hErFWiyTwecwVAn1/Ur1v/u6eEcd4JuDNyIBZ5d5BgS+xegXFwHGCq9ClSu99SPerw8RE8F7AChc=@lists.linux.dev
X-Gm-Message-State: APuU4Z9cz4iPQN7p+INdTOv6iQ5p6Zl3olEKv9XKwzk4A+LnMSO5gApB
	Qt+TnKqNSJsvdJPfrFnHO9CD9TTuNBy2sqVgUvqIQ+nA7WZnZe9k0G8s
X-Gm-Gg: AZFdTZe6jVGox2vrl2vlnPdqqlcKKx0KV6lHrhRnr92W9Ln1kI+p0Ei+Z1KFU+BxDSN
	Ot82W+bjK3yhg5bllq8lAIuz1VVVykBjNo0nnn7kVq6jXGiCsbqFbO1juHnUu8CJvEMotLbMQpI
	gpff479Qw6Q/Shznw8Zc6YF0X0HIDUT0rjGC8fukzJkz5nlPGoyuMMyIVbSK+AkyjHRubT7+tGz
	JIA6vi6p+Ktd4PC1nY74y/446yM7vPIIW8ncvl9hPvtHGg4nSQeg7sdN/Bru4sJICZRjblPR9Y9
	wGmXYJ5rKphsZCTiyYptCpzqU6CIUILM/k7gO7rPZswJr+BlQGtIC4qJtmajJSbV2GaWO1gD6JA
	xvGZw2JckV9L7cjmyag9TX7967bO71fpbUOmSSEK+oHL0Q1fACp4FYakuSK44EP47qaMu05H6hK
	zEFEmpB2tRz+iTjSm/05dpIe+gmwaUYOR6nG6+4GVQ4eKo47lxm/Molgy+uVKgeu+CeAWlYzJuE
	udOct6pxmlDkeSWTdiSG0QZ+kxRUynRP6Oet1MsH504SPHtPYGy37H3g5bLGL3TFsKbuZ/+JmWU
	Gt7eJchQ26SuzD7PZl0dx33hzIwpA1rYZVIj1A==
X-Received: by 2002:a05:600c:3113:b0:4a2:267:25b3 with SMTP id 5b1f17b1804b1-4bb8882a4b9mr748164015e9.35.1796090009601;
        Mon, 30 Nov 2026 17:53:29 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:29 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 26/43] arm64: Convert KVM and hugetlb size switches to if/else
Date: Tue,  1 Dec 2026 01:51:58 +0000
Message-ID: <20261201015240.1017259-27-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PMD_SHIFT, PUD_SHIFT, CONT_PTE_SHIFT
and the corresponding _SIZE macros are no longer compile-time constants,
so they cannot be used as case labels in a switch statement.

Convert the switches that use them to if/else chains: the vma_shift
handling in kvm_s2_resolve_vma_size(), and __hugetlb_valid_size(),
num_contig_ptes(), hugetlb_mask_last_page() and arch_make_huge_pte() in
hugetlbpage.c. The decisions made are intended to stay the same as with
the switch statements.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 1cd569027d7d41ba43eedde8d483618ac38e2426)
---
 arch/arm64/kvm/mmu.c        | 29 +++++++++------------
 arch/arm64/mm/hugetlbpage.c | 50 ++++++++++++-------------------------
 2 files changed, 28 insertions(+), 51 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 86aa0b6fa8b5..c3a5ee486ae8 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1929,29 +1929,24 @@ static short kvm_s2_resolve_vma_size(const struct kvm_s2_fault_desc *s2fd,
 		vma_shift = get_vma_page_shift(vma);
 	}
 
-	switch (vma_shift) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SHIFT:
-		if (fault_supports_stage2_huge_mapping(s2fd, PUD_SIZE))
-			break;
-		fallthrough;
+	if (vma_shift == PUD_SHIFT) {
+		if (!fault_supports_stage2_huge_mapping(s2fd, PUD_SIZE))
+			vma_shift = PMD_SHIFT;
+	}
 #endif
-	case CONT_PMD_SHIFT:
+	if (vma_shift == CONT_PMD_SHIFT) {
 		vma_shift = PMD_SHIFT;
-		fallthrough;
-	case PMD_SHIFT:
-		if (fault_supports_stage2_huge_mapping(s2fd, PMD_SIZE))
-			break;
-		fallthrough;
-	case CONT_PTE_SHIFT:
+	if ((vma_shift == PMD_SHIFT &&
+	     !fault_supports_stage2_huge_mapping(s2fd, PMD_SIZE)) ||
+	    vma_shift == CONT_PTE_SHIFT) {
 		vma_shift = PAGE_SHIFT;
 		s2vi->max_map_size = PAGE_SIZE;
-		fallthrough;
-	case PAGE_SHIFT:
-		break;
-	default:
-		WARN_ONCE(1, "Unknown vma_shift %d", vma_shift);
 	}
+	if (vma_shift != PUD_SHIFT &&
+	    vma_shift != PMD_SHIFT &&
+	    vma_shift != PAGE_SHIFT)
+		WARN_ONCE(1, "Unknown vma_shift %d", vma_shift);
 
 	if (s2fd->nested) {
 		unsigned long max_map_size;
diff --git a/arch/arm64/mm/hugetlbpage.c b/arch/arm64/mm/hugetlbpage.c
index ff1f53e435e1..447e832ad512 100644
--- a/arch/arm64/mm/hugetlbpage.c
+++ b/arch/arm64/mm/hugetlbpage.c
@@ -47,16 +47,12 @@ unsigned int arch_hugetlb_cma_order(void)
 
 static bool __hugetlb_valid_size(unsigned long size)
 {
-	switch (size) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	if (size == PUD_SIZE)
 		return pud_sect_supported();
 #endif
-	case CONT_PMD_SIZE:
-	case PMD_SIZE:
-	case CONT_PTE_SIZE:
+	if (size == CONT_PMD_SIZE || size == PMD_SIZE || size == CONT_PTE_SIZE)
 		return true;
-	}
 
 	return false;
 }
@@ -100,16 +96,13 @@ static inline int num_contig_ptes(unsigned long size, size_t *pgsize)
 
 	*pgsize = size;
 
-	switch (size) {
-	case CONT_PMD_SIZE:
+	if (size == CONT_PMD_SIZE) {
 		*pgsize = PMD_SIZE;
 		contig_ptes = CONT_PMDS;
-		break;
-	case CONT_PTE_SIZE:
+	} else if (size == CONT_PTE_SIZE) {
 		*pgsize = PAGE_SIZE;
 		contig_ptes = CONT_PTES;
-		break;
-	default:
+	} else {
 		WARN_ON(!__hugetlb_valid_size(size));
 	}
 
@@ -321,22 +314,16 @@ unsigned long hugetlb_mask_last_page(struct hstate *h)
 {
 	unsigned long hp_size = huge_page_size(h);
 
-	switch (hp_size) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
-		if (pud_sect_supported())
-			return PGDIR_SIZE - PUD_SIZE;
-		break;
+	if (hp_size == PUD_SIZE && pud_sect_supported())
+		return PGDIR_SIZE - PUD_SIZE;
 #endif
-	case CONT_PMD_SIZE:
+	if (hp_size == CONT_PMD_SIZE)
 		return PUD_SIZE - CONT_PMD_SIZE;
-	case PMD_SIZE:
+	if (hp_size == PMD_SIZE)
 		return PUD_SIZE - PMD_SIZE;
-	case CONT_PTE_SIZE:
+	if (hp_size == CONT_PTE_SIZE)
 		return PMD_SIZE - CONT_PTE_SIZE;
-	default:
-		break;
-	}
 
 	return 0UL;
 }
@@ -345,22 +332,17 @@ pte_t arch_make_huge_pte(pte_t entry, unsigned int shift, vm_flags_t flags)
 {
 	size_t pagesize = 1UL << shift;
 
-	switch (pagesize) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
-		if (pud_sect_supported())
-			return pud_pte(pud_mkhuge(pte_pud(entry)));
-		break;
+	if (pagesize == PUD_SIZE && pud_sect_supported())
+		return pud_pte(pud_mkhuge(pte_pud(entry)));
 #endif
-	case CONT_PMD_SIZE:
+	if (pagesize == CONT_PMD_SIZE)
 		return pmd_pte(pmd_mkhuge(pmd_mkcont(pte_pmd(entry))));
-	case PMD_SIZE:
+	if (pagesize == PMD_SIZE)
 		return pmd_pte(pmd_mkhuge(pte_pmd(entry)));
-	case CONT_PTE_SIZE:
+	if (pagesize == CONT_PTE_SIZE)
 		return pte_mkcont(entry);
-	default:
-		break;
-	}
+
 	pr_warn("%s: unrecognized huge page size 0x%lx\n",
 		__func__, pagesize);
 	return entry;
