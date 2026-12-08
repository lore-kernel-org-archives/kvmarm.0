Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771038;
	b=aPGPyu2rJqfhH5ljKhN0ee+C6Osb+LID71bbn8TBYJ/eUG0B0OXCgY2v5qU13dcW5X7a
	 7T0gf1AdtGm4YBdJMjR3Dss9nEwUsrAk5wy+O/6cr1XqGKL3nZAEPN2VWbI/q7fM5HG0y
	 ugHRBZoFIcZbLhP/yWrz2es2HhJIJV6IinHEWGqGgON1GDD6TasgnlaNf7v+oJiCv26l5
	 lDcrmZQqpuHEPI8OMlQ7vBhzMhUTfjNtonxhVbcUCN0nZYWe45B9onrvyiHXW2ByckLay
	 1uAKPW7K0cCN6GmHBr5SUGWHiaMCyIA4KdVmkRCPfIiaCl1KD/GcXc78Ya3hbCil+0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
	b=AzTOfumHtc36j/KVwMaQeTdTGHLAq6DDDoXAKO6y8szBq0CCdSm256Ui7rOL37ykRZSa
	 jIWQwnwpcwrZg9hE+2lddi23ZZH9sW4oJoC82gPwrq7lQGbCV6NUHVSgwvmcrV1AhJbHs
	 fcDdmeFqHpfVDhXkVZZTn/22BXc5mAWWuDvu7Fv/91N8oI9H2zWHnulVLfDyQs7TZl3Ke
	 Vh8ZNbpOMF+kVzBYSTxay9apz1ngmVJuaxWy5XZHrlEadI5A9a3ZCOvDwj0RTGOnqQr6b
	 H8/eUfIuvo+OJZ7SJssEwD+ORZrv7xG8TXRWKhhuF64p1V9tRD6L00cqTJpqB19LHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UPmrsEYk;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1945606A689
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 23:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1945606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UPmrsEYk
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c734afb8deso345044b6e.1
        for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 15:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771036; x=1797375836; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=UPmrsEYk7YzX8mbMZTrQ0wifySlsxkEG9L/2MxO5Vfv0I9v0lw/Kv2dBfLD2dkfVIt
         tQYHyytfRWLG3tyL3GMwNJCnUkkVqLW9o4ltLeQpgfbQsz0vt/+9I1PMM3cNMwU7lbUE
         HWKSj/PC6skdY37JcOGfvaytp7/z+Du4R9ckTnj/mgA4jmbm02MvjxpkL9drtOgWsGKp
         gZuIXwf1CJjgnZFsmYmQyL3cKXeLSmw974JhEQlMoVS1rFsPR1Bi/gZ9XF7MRdbH0d63
         s60ce200JzhX5matAioS7S4HBpSkzE5ROUgSL7uV5bGD/Bj+lWzVtAZrUKHW+IAYf7ln
         JLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771036; x=1797375836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ9S4+/waKL6LNMXlY5vw/LvmD6dKujTXaeyC/6pk90=;
        b=hGdfj9Wn8A92gnOe3kWoSVLEzsRQo94ABXfJ91X3JqD4NJVmZ3ptXvsGT6rXRQokb4
         RDgGlO7cm+K1VFjuzxOtW+A7g5tORzEesFxUjG0zChtcl+QTr26nRmrjFPRDc5HNyPK7
         3H+uUX7Vd5HDd5UmPnjrhZ+GumMB8R1KcI4r+GdYboyLjc7l20RFaUsbNFG2sw7NPuW/
         RHdBJ9IVAwqagGrRIPJhZZZMSEj7P1usKXlHupA1yr9DDGAfMLYBvexvlOqPuEUihjFB
         LyMWr5pM9dvzUwzuhl5LFBshFmXd/f0hiKc3zcA8TscGeqDYpZubEV9M684BDyp9WMYR
         bqFw==
X-Forwarded-Encrypted: i=1; AL+hErEdHwPzTM8S5xQVUoUvdTUZ7gp75Ic2ePxteTqS4/BmgJEkUJ4RDxyFr+vm8LCjMw/upgP2DM4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Xf7IrD0/eSLdgkwREM8DJ1FSMsZYmrmJp445gTKanisXLlkiW
	weN3yAUnXEyyzf56yxOrOnjFKxhsaZgvSLOURo0Qb86+kT5H37nrjqFChK4mhZfA3VBu/FRg0E3
	H8BM1bjqxC0WDblaW1g2bxadPsA==
X-Received: from jats9.prod.google.com ([2002:a05:6638:2589:b0:619:e71d:8104])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:e84:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-57f93e2dd00mr746444b6e.14.1796771036473;
 Tue, 08 Dec 2026 15:03:56 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:52 +0000
In-Reply-To: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-2-coltonlewis@google.com>
Subject: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

kvm_pgtable_stage2_unmap_tracked() can be called with a size smaller than
a tracked block mapping (for example, from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block).
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table, but kvm_remove_guest_s2_mappings() only removes tracking
entries fully enclosed by the unmap range, leaving a stale
kvm_guest_s2_mapping entry behind in guest_s2_mappings.

Partially overlapping entries cannot be removed unconditionally, because
the tracked range may instead contain smaller page mappings in a child
table (such as under dirty logging) that remain valid outside the
unmapped range.

On a partial overlap, look up nested_start in the shadow page table with
kvm_pgtable_get_leaf() and remove the tracking entry when no valid PTE or
child table remains at its tracked granule size (!kvm_pte_valid(pte) &&
kvm_granule_size(level) >= map_size). Since kvm_pgtable_stage2_unmap()
has already unlinked any empty child tables, a single lookup at
nested_start is enough to tell whether the entire tracked range is empty.

Fixes: 5491980c1a41 ("KVM: arm64: nv: Track guest stage-2 mapping removal")
Signed-off-by: Colton Lewis <coltonlewis@google.com>
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
---
 arch/arm64/kvm/nested.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d6..3dcf2ea54873e 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -928,6 +928,27 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
 
+/*
+ * Each tracked range [nested_start, nested_start + map_size - 1] is aligned
+ * to one host stage-2 granule. After kvm_pgtable_stage2_unmap() unlinks any
+ * empty child tables, an invalid leaf at or above that granule level means
+ * neither a block mapping nor a child table remains in the tracked range.
+ */
+static bool guest_s2_mapping_unmapped(struct kvm_s2_mmu *mmu,
+				      gpa_t nested_start, size_t map_size)
+{
+	kvm_pte_t pte;
+	s8 level;
+
+	if (!mmu->pgt)
+		return true;
+
+	if (kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0))
+		return false;
+
+	return !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size;
+}
+
 void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 				  size_t size)
 {
@@ -944,18 +965,24 @@ void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
 
 	node = interval_tree_iter_first(&mmu->guest_s2_mappings, nipa, nipa_end);
 	while (node) {
-		unsigned long nested_start;
+		unsigned long nested_start, nested_end;
+		size_t map_size;
 
 		next = interval_tree_iter_next(node, nipa, nipa_end);
 		mapping = container_of(node, struct kvm_guest_s2_mapping,
 				       nested);
 		/*
-		 * Tracking must be conservative on removal, only remove
-		 * mappings that are within the unmap range.
+		 * Remove the tracking entry if it is fully enclosed by the
+		 * unmap range, or if a partial unmap left no shadow mappings
+		 * anywhere in its tracked range.
 		 */
 		nested_start = s2_mapping_to_nested_start(mapping);
-		if (nipa <= nested_start && nipa_end >= mapping->nested.last) {
-			interval_tree_remove(&mapping->nested, &mmu->guest_s2_mappings);
+		nested_end = mapping->nested.last;
+		map_size = nested_end - nested_start + 1;
+		if ((nipa <= nested_start && nipa_end >= nested_end) ||
+		    guest_s2_mapping_unmapped(mmu, nested_start, map_size)) {
+			interval_tree_remove(&mapping->nested,
+					     &mmu->guest_s2_mappings);
 			interval_tree_remove(&mapping->canonical,
 					     &kvm->arch.mmu.guest_s2_mappings);
 			kfree(mapping);
-- 
2.56.1.987.g2ec0ab4260-goog

