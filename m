Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090027;
	b=CCBwZ1T5mktUikDGAW/0pddKFSSItfCv/C0iDQZBLYFREcX2rq6JKdp+qj/A7RJO2gvA
	 avtV+GHdLp6N9E7YFhScTga/2FHC21Ua+WKm8w/5CREJr1vU8qc/uyLOAiMOyAxceHbS0
	 VJyeR08Yo6CRFqsVGsavCEVaqF02PcaPgQNp/yDP91DwTMle2wbrgADpxvTQCqHi24uRe
	 vbK75CWQHQmna1wfW+OeLefDdNfnXXQFi69WePD29jidiAbdc16LrFrg4CLMJMH4RjA97
	 Sf0bQ0CClGTLY87etARvo3MG5OKGoMp9ialZOq5knjOtsw0ZRI5uGGWZDJmKjcdFICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZtQl3iNbA/t6+k0iqSObjgY6IPVRuQVREJeFIc6SU+k=;
	b=dSUVfGSDNN1pRj5gDStELNeUSBItODTl7uKyAJoCe72bM8nusOUpwvXnmEaCatyTIqb8
	 U2D6/oG8898HEw+06w3NPLxVKqycclG0q/lxcTBH0tGFOB/FRzvMQm2uqUZmMuWRuqR0u
	 cYl8w2EIRzews0yRCQbQGFLodnv4tkzOQwHrjtNySGRqoeAIb9CbPqxxoUfw46mNRjXqy
	 OcnLgcekbt58KIijtpXBrCWi3wl4YeLskwsRV15BzYfD6qYGGL7PbhDGHq5eZ0d/1RzyC
	 8VYGbVkDnKHF45DY/0Hc1ggqYJ7STIkpdfbOQIbRVUfeM6+jmVIH4KYK9znFOu5mfkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPz9AGIW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD5B606A31A
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 01:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPz9AGIW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6429695e9.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 17:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090026; x=1796694826; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtQl3iNbA/t6+k0iqSObjgY6IPVRuQVREJeFIc6SU+k=;
        b=WPz9AGIWGJDRqi6Uf4Br/h3pQT4lupSZ96Ew8XmGx5jBkkO4bWI5juflFI8Hxp+NwO
         Tbxrxh0PbktbRac5EKp9ahEFZK9amDCl1T4G0MA6SiE4WTY4OPSKHG50RZLJWWo4U+Qz
         RVL0nPDQ+8M0eFNyR4gO6M3ZVjGXi+3Wzbz6Yvx2xcMdq+W5YJHSMd1qvis3TFpDsPTb
         HYDV9osdD5RbOo3oPK3h65gumqegHIlfwbcUEPMbEgenTRTWuja8SWLBgnHBCviAyG8C
         oNzmnFwdFGm+bzdVF4FtoCylIX45EXW+kR7oJIpnouy1g2XY/SZ4FDSmyDQPjsEzgNV5
         mMbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090026; x=1796694826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZtQl3iNbA/t6+k0iqSObjgY6IPVRuQVREJeFIc6SU+k=;
        b=kd0RqJ9Gx/0fxiIDHLY5uLuKbrtlL9u1JpAmx0Dn5WVJ+avYOgwKmcJCqFVkRYx77p
         b8f+seZlE4HE+lMpqq+JVpZ+b3g8J2oRkArKx3PV0usI9K/YVfC7H4mzjkiX441+XY5a
         ukp99cImenTcuNSBPPafgoFxfdFof1wdJXom3vA0TtSeBsptzlpBrNvmAYMBc+5Ztoyy
         dIk47cfhMwxr8c6CV0ENxfj1xO8GjtQrjKOqjrTvUY+5aYnFaGiWHYBksIX/+oimt/Xc
         a2oEgMq2yEhx+Vpi5mhK+fwmeKulfNe2GdT+r87lgJB9O6TrFqvug6LzBUgk6tdCmLJk
         D9OA==
X-Forwarded-Encrypted: i=1; AL+hErFOdnVRRXT7T+hNa2cBaE/FTIx9yz5AcgjHDSUDRRcZtcmWS9uxvjAxMjZRXKcokBodfs0h7SA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+POnJ3YWPuAB58pPjYgs56IlSC2DrA65PQ8IqJ5Bg0vZlpJ47m
	OEja1hO5MW++ap75fwU7Xua4tjNwSzunT4IqcLKYB8zI4QHYMVoaFq6J
X-Gm-Gg: AZFdTZdxK8yN7eKqUcVx9vnj/iWJZlZZEo+OyGtOeiAPLaOiZbzo2ZzDJjpGOQk7CRj
	NXvMzy+u1iN59VTriPB7m1KMq8eXxVf4tAUOiRgISjcS3W6wXk2TFuVvISQr58W1T4S5P3FGExU
	aYkTCEvQiJrf3+XgmUu78gBpKGJuSPyaFd5bcqBw0IX6vnQ9kl71UmreEqMEGyRxrUOfbo9qPli
	ilI3PaNpcPLESNqz5SDyV27xrOF4b239kY6xCzy7hZVt8QwMMctxig71abMyQvSbqLU/6MZnwCq
	gxHbMkDCbPpxxtu8Af1N0gfbtaj3Lj1gRpBBc3b3VDYAgpLo77G3k/sGrc+uTx7bHMtRLV56JpF
	Yfa76NOwwL9u+virLCPEoA3myPTxiohpln8x2XZjbVCbuqb1983Hkl70g3F+wPy5/YI4t3joCF3
	9/9Pm9258T3Fn/LlT3mKP6B/1RJy5O6bISdi1dDjghbDy6ryhb+61R5hqemNWRYjqywBx4ka6Jq
	g/sRm40EPtZxNkCAvQwcM/Pfr5+/mcTHmyxoi2fx7vxnpoDAIJ4WZMH3ukCiBb5qhyT9d4E1+sy
	2/qDuhD0C+R3pL4RWtrDjBTZTxgoy8plyRTI1w==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr489521835e9.2.1796090025583;
        Mon, 30 Nov 2026 17:53:45 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:45 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev
Subject: [RFC PATCH v2 36/43] arm64: Convert remaining page-size switches to if/else
Date: Tue,  1 Dec 2026 01:52:08 +0000
Message-ID: <20261201015240.1017259-37-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With boot-time page size selection PMD_SIZE, PUD_SIZE, PAGE_SIZE and the
CONT_*_SIZE values are not constants, so they cannot be case labels in a
switch statement, and PAGE_SHIFT cannot be used in a preprocessor
conditional.

Convert the remaining switches on those sizes to if/else chains in
__flush_hugetlb_tlb_range(), __set_ptes_anysz(),
__ptep_get_and_clear_anysz() and __ptep_set_access_flags_anysz(). In the
nVHE hypervisor, replace the "#if PAGE_SHIFT < 16" selection of the
fixblock slot with a HAS_FIXBLOCK C expression, so that
create_fixblock() and hyp_fixblock_map()/unmap() choose at run time
between the fixblock and the fixmap. Align __bss_pgtbl to PAGE_SIZE_MAX
so that statically allocated page tables are aligned for any selectable
page size.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit e39ee24baa88970efb2d8cc4f088715f28a6001f)
---
 arch/arm64/include/asm/hugetlb.h | 15 ++++++---------
 arch/arm64/include/asm/linkage.h |  2 +-
 arch/arm64/include/asm/pgtable.h | 24 ++++++++----------------
 arch/arm64/kvm/hyp/nvhe/mm.c     | 30 ++++++++++++++----------------
 arch/arm64/mm/fault.c            | 12 ++++--------
 5 files changed, 33 insertions(+), 50 deletions(-)

diff --git a/arch/arm64/include/asm/hugetlb.h b/arch/arm64/include/asm/hugetlb.h
index d038ff14d16c..b8487e8c9cf8 100644
--- a/arch/arm64/include/asm/hugetlb.h
+++ b/arch/arm64/include/asm/hugetlb.h
@@ -73,20 +73,17 @@ static inline void __flush_hugetlb_tlb_range(struct vm_area_struct *vma,
 					     unsigned long stride,
 					     tlbf_t flags)
 {
-	switch (stride) {
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	if (stride == PUD_SIZE) {
 		__flush_tlb_range(vma, start, end, PUD_SIZE, 1, flags);
-		break;
+		return;
+	}
 #endif
-	case CONT_PMD_SIZE:
-	case PMD_SIZE:
+	if (stride == CONT_PMD_SIZE || stride == PMD_SIZE) {
 		__flush_tlb_range(vma, start, end, PMD_SIZE, 2, flags);
-		break;
-	case CONT_PTE_SIZE:
+	} else if (stride == CONT_PTE_SIZE) {
 		__flush_tlb_range(vma, start, end, PAGE_SIZE, 3, flags);
-		break;
-	default:
+	} else {
 		__flush_tlb_range(vma, start, end, PAGE_SIZE, TLBI_TTL_UNKNOWN, flags);
 	}
 }
diff --git a/arch/arm64/include/asm/linkage.h b/arch/arm64/include/asm/linkage.h
index d1f7a16729d2..2eb3c0f933e3 100644
--- a/arch/arm64/include/asm/linkage.h
+++ b/arch/arm64/include/asm/linkage.h
@@ -45,6 +45,6 @@
 
 #define _THIS_IP_ ({ unsigned long __ip; asm volatile("adr %0, ." : "=r" (__ip)); __ip; })
 
-#define __bss_pgtbl __section(".bss..pgtbl") __aligned(PAGE_SIZE)
+#define __bss_pgtbl __section(".bss..pgtbl") __aligned(PAGE_SIZE_MAX)
 
 #endif
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index c625fe7f8452..7cdff90a3b7e 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -635,21 +635,17 @@ static inline void __set_ptes_anysz(struct mm_struct *mm, unsigned long addr,
 {
 	unsigned long stride = pgsize >> PAGE_SHIFT;
 
-	switch (pgsize) {
-	case PAGE_SIZE:
+	if (pgsize == PAGE_SIZE) {
 		page_table_check_ptes_set(mm, addr, ptep, pte, nr);
-		break;
-	case PMD_SIZE:
+	} else if (pgsize == PMD_SIZE) {
 		page_table_check_pmds_set(mm, addr, (pmd_t *)ptep,
 					  pte_pmd(pte), nr);
-		break;
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	} else if (pgsize == PUD_SIZE) {
 		page_table_check_puds_set(mm, addr, (pud_t *)ptep,
 					  pte_pud(pte), nr);
-		break;
 #endif
-	default:
+	} else {
 		VM_WARN_ON(1);
 	}
 
@@ -1360,19 +1356,15 @@ static inline pte_t __ptep_get_and_clear_anysz(struct mm_struct *mm,
 {
 	pte_t pte = __pte(xchg_relaxed(&pte_val(*ptep), 0));
 
-	switch (pgsize) {
-	case PAGE_SIZE:
+	if (pgsize == PAGE_SIZE) {
 		page_table_check_pte_clear(mm, address, pte);
-		break;
-	case PMD_SIZE:
+	} else if (pgsize == PMD_SIZE) {
 		page_table_check_pmd_clear(mm, address, pte_pmd(pte));
-		break;
 #ifndef __PAGETABLE_PMD_FOLDED
-	case PUD_SIZE:
+	} else if (pgsize == PUD_SIZE) {
 		page_table_check_pud_clear(mm, address, pte_pud(pte));
-		break;
 #endif
-	default:
+	} else {
 		VM_WARN_ON(1);
 	}
 
diff --git a/arch/arm64/kvm/hyp/nvhe/mm.c b/arch/arm64/kvm/hyp/nvhe/mm.c
index 83b74c5223c3..ede688d8a5f1 100644
--- a/arch/arm64/kvm/hyp/nvhe/mm.c
+++ b/arch/arm64/kvm/hyp/nvhe/mm.c
@@ -391,15 +391,12 @@ static int create_fixmap_slot(u64 addr, u64 cpu)
 	return kvm_pgtable_walk(&pkvm_pgtable, addr, PAGE_SIZE, &walker);
 }
 
-#if PAGE_SHIFT < 16
-#define HAS_FIXBLOCK
+#define HAS_FIXBLOCK	(PAGE_SHIFT < 16)
 static struct hyp_fixmap_slot hyp_fixblock_slot;
 static DEFINE_HYP_SPINLOCK(hyp_fixblock_lock);
-#endif
 
 static int create_fixblock(void)
 {
-#ifdef HAS_FIXBLOCK
 	struct kvm_pgtable_walker walker = {
 		.cb	= __create_fixmap_slot_cb,
 		.flags	= KVM_PGTABLE_WALK_LEAF,
@@ -409,6 +406,9 @@ static int create_fixblock(void)
 	phys_addr_t phys;
 	int ret, i;
 
+	if (!HAS_FIXBLOCK)
+		return 0;
+
 	/* Find a RAM phys address, PMD aligned */
 	for (i = 0; i < hyp_memblock_nr; i++) {
 		phys = ALIGN(hyp_memory[i].base, PMD_SIZE);
@@ -435,31 +435,29 @@ static int create_fixblock(void)
 	hyp_spin_unlock(&pkvm_pgd_lock);
 
 	return ret;
-#else
-	return 0;
-#endif
 }
 
 void *hyp_fixblock_map(phys_addr_t phys, size_t *size)
 {
-#ifdef HAS_FIXBLOCK
+	if (!HAS_FIXBLOCK) {
+		*size = PAGE_SIZE;
+		return hyp_fixmap_map(phys);
+	}
+
 	*size = PMD_SIZE;
 	hyp_spin_lock(&hyp_fixblock_lock);
 	return fixmap_map_slot(&hyp_fixblock_slot, phys) + offset_in_page(phys);
-#else
-	*size = PAGE_SIZE;
-	return hyp_fixmap_map(phys);
-#endif
 }
 
 void hyp_fixblock_unmap(void)
 {
-#ifdef HAS_FIXBLOCK
+	if (!HAS_FIXBLOCK) {
+		hyp_fixmap_unmap();
+		return;
+	}
+
 	fixmap_clear_slot(&hyp_fixblock_slot);
 	hyp_spin_unlock(&hyp_fixblock_lock);
-#else
-	hyp_fixmap_unmap();
-#endif
 }
 
 int hyp_create_fixmap(void)
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..0880f6456b49 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -253,19 +253,15 @@ int __ptep_set_access_flags_anysz(struct vm_area_struct *vma,
 	 * flush_tlb_fix_spurious_fault().
 	 */
 	if (dirty) {
-		switch (pgsize) {
-		case PAGE_SIZE:
+		if (pgsize == PAGE_SIZE) {
 			level = 3;
-			break;
-		case PMD_SIZE:
+		} else if (pgsize == PMD_SIZE) {
 			level = 2;
-			break;
 #ifndef __PAGETABLE_PMD_FOLDED
-		case PUD_SIZE:
+		} else if (pgsize == PUD_SIZE) {
 			level = 1;
-			break;
 #endif
-		default:
+		} else {
 			level = TLBI_TTL_UNKNOWN;
 			WARN_ON(1);
 		}
