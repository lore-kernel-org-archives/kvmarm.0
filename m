Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170418;
	b=qyIuFAjQCagpv2NUh6BGnmga4sGb3q4K6mAGSpc/1XCDPvxReV/7l2Qbq+pBOMnUche7
	 ANL3gygWAd0M3qlWYJl0JXYswZN/i5ZvX9WEe6rx9D7oYBttPuk20wSi+SMaNFecir8d/
	 QynoiGbvDDd+KaejrmJPH10czHfpv4th+yKWXavOQ5ld8ml9AmsK+vBxocl3liF3fUm73
	 pfxk7oLlW+LquUy/HbJd9twBjoI9WWXV0+uyVPcOJwJQ3+Wkil/kGvw87L60Zx4J+yd9b
	 VvgC7sP4/6ZH/xTzcXTNRm6di9zlqoYJ5BJE4bfx2rVD/Dfw3pv+B4ppkBiMiJwzklQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OVdZ7nEYSjbmdas8KwAVCG7B+bFdqh6CLGD3hNa2hxA=;
	b=O14sGq21NPjZv7Sm6/ZDNAvCFVONPsfdk7E6wYfdQ6tLqBsVZjXKFnRNDPhzifz0/yfs
	 XnZPt9x167iBTZ0+fv8SaVjIrN7DmfmAH1FVaEQ8qQH3iPHlKQRGnezj5adZOI9vQSLlS
	 rIjtnpPqiq2DdzXvD5qB8t/pE8SvKG1rG8/1FhBBvcgz860SrQEVf6oLVvL1ofp+pcdtS
	 HEQX6A3jLLKgbxjUtWexStyfLeNEjCTaDIsmUSsaPcNY9GvniQnmlakqT0Kmw/+5mZCUm
	 5Kbw4PsjG9RoO2QV8ujPtijGkbAjwkezlZhC3HLxReQHd28dfD6cvLiNZbn8iQFi/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGqvKyxJ;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2415606A32D
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 00:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2415606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGqvKyxJ
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862a8fcc3caso11926212a34.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 16:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170416; x=1796775216; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVdZ7nEYSjbmdas8KwAVCG7B+bFdqh6CLGD3hNa2hxA=;
        b=RGqvKyxJFQgLLbmwstiS63fbYJSVnUymuzbwDM2bWcojmIy9HNYk9VjNaNB/45GNK0
         XkgxEo9GYQQnv4cf4488zyMtiptrgKdhG0mhH2doCaDYMRvw4jKCGWwNWLbbOzPoGBCH
         7wnNHfWtp9+Hv+rKOw/RZdr0NvGMCItTI8RXlSVl/+jI7qXBh3Scd3/9HJflUZze6X1W
         bs0UhnzYgXi6eMShGLU7hg+3xJgeVoB+aZz/nOp3PRyBiXfd/F2rtyH8FDvDWrAlACEP
         3wXYZ98YW4R0CzO4LrZeAKTL65EE5bVUmv1cwYNBG0Cy1iOeq9dXF2TXgbNFHh1Xq2ZY
         CWYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170416; x=1796775216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVdZ7nEYSjbmdas8KwAVCG7B+bFdqh6CLGD3hNa2hxA=;
        b=QMF486xoOg4Lq+yjwn8lUiyI+DqRquvF9XhVoz3dZdvg4UwwLqwjQKvtQFc6P6o95j
         1V4M7sUYegFIraykHBrBLKklD3yIIAJn8FezQd6Vp65yaoZc4Um5gU/fQXdQZOXKHchA
         dHwqGnoqXsdJmqRleaoNsxvblnrkTZuvId0dfyS79lwLhzr3DKtpZlzroQgxcu8CrWL1
         I1me5YD2EtMXb7d5cS/jOrOkvkDl+f0QfVbGJX18rmTKBFlWBVfC+a389rtJdmBIoiUi
         273ea77c1fSUZ/pQwe7cbTQlEJvGbs7nZ5Zs7BGdL8EcTluWt301LN21+Kb1gUEFUeCN
         lS8w==
X-Forwarded-Encrypted: i=1; AL+hErEJnOBfzOnw/dRSFPGqa0P6m6pnrE/oWBdWQ5CHJdTs5MYB2hypVxKtVbEukDJcFplLXwvxXSM=@lists.linux.dev
X-Gm-Message-State: APuU4Z98CE0oAsAnbguCiQJHlkDnnBf0F27K3zyv/Y2qkRo3zQzCVdMO
	nF6h8TZniInWHUNJO50Rbrcx+N+LiJN6513PC9zUoTfhTdBNs40B+ZRDH+J3+SaEFqqvMuC4eN0
	tcXdkkKTvsAw5ej44caHHPZ3DLg==
X-Received: from ilbel20-n1.prod.google.com ([2002:a05:6e02:5014:10b0:54e:ab26:adde])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3cb:b0:4f6:a430:1822 with SMTP id 5614622812f47-57a056c86f8mr42311218b6e.7.1796170416338;
 Tue, 01 Dec 2026 16:13:36 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:34 +0000
In-Reply-To: <20261202001335.2306714-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-2-coltonlewis@google.com>
Subject: [PATCH v3 1/2] KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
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
2.56.1.911.g883d8bcb20-goog

