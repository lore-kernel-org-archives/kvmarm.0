Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323533;
	b=MwRYCqbcgMf7dTVAjUz/4y/1OY4r0e/nL6mqinElu7sFNugXtZOyPT7/qTqWwPNlFwXh
	 pVI8U4Pksg8ZDDzOnV7AaOaoXcT3UOOKy2jYFwPkMsl1cz5FNrs9bXq/kY/CAzpuaeBXY
	 qb3xr/v/ytheUBNInRsBANWXR+PvLEIwSXSpXH1N1kjjIVyVkdPunycZiK8qCsWk2eWo9
	 ipXBWMqGXEZJf044jqDKRESHGxr5evqX95ytrLm7vSoZC+QLGLjxh7I7rR80DaRkZkIoz
	 UCOXLA3eO+a6JGKrqt5MTCIqH5MYbf+qwSjhpcB0DEb070whJoFgvsua/UffDf1c8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323533;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9fN1imcPNMA9sa7LQ5xbkmQgu0GosUB8v3s58QPXWTw=;
	b=DMep8MTHU49pyH7Dr8scbBp1Q13Gzz2JRNGiDL0pI0juWnSAen3/NJHB8UvyGDpE4eUu
	 /+8q/Oaxj5uleD/2ekk8ZBGjUGn6Ya9lfcnSnz+UhCLPug/+9KSu2T9NAlJh9D3r5WAxU
	 PidsfwelyxIAjdM4OWc9y4MB4vEZuF2vPXFgPnWu1ZWSDvM1n5q7VPI3YTsighV1z1VG2
	 mTNEk6E3YuNQ7t17azf8jyke2xewrmm4afnVsA15nDhptbgUYxdoW3DChNWEWt3NzkeiM
	 yv6afjUm7s3JvX/W2Y882ko1nAokF87sWFBB6EMY7P7pXkv1zBwSWvrMnsQ93uZPSeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm3Ir11R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993A3606A32D;
	Thu,  3 Dec 2026 18:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm3Ir11R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A201F00893;
	Thu,  3 Dec 2026 18:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796323533;
	bh=9fN1imcPNMA9sa7LQ5xbkmQgu0GosUB8v3s58QPXWTw=;
	h=From:Date:Subject:To:Cc;
	b=Hm3Ir11R511GOeDsSkhj73xI0ovGFzDw3fJZFOK2VrOqjJgA4tM4b8qR5w5qnCu4S
	 CeVkzmAZn9A/ICOZscvUL2ofFM6paB6Zo1zA5MEnAZPQJSpPmm7M/djT3R0aMoGw7x
	 nKwWlZ2vOMUcfwrkfXt2av8GJ7otKC733yRAB4V7yoJ3nrFSZrhOLUqAPVYyZkNCbC
	 v+wEQohKr4BK+J9kSLbFRtN6CKJL0J9tFbvngfN5BFQ2F2RkE0yeyeFkL8TTzkiKT0
	 ibv53pVurQFqEmaOknAB5DUH57DgsPEyqjs5jEHXH8WMRY/xo5B7iAUg1feQSo7THf
	 cqAGVpjpAw2uw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 03 Dec 2026 18:45:24 +0000
Subject: [PATCH v2] KVM: arm64: Unconditionally top up the mmu memcache on
 user fault
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fix-nv-cache-topup-v2-1-afc8fc1f87a2@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7RhmNBVccQ/DopYpNJqWtNhoC
 He3cgCX7+f/91dIEp0kuFYrRMkuueAL8KECM2k/CrqhMHDNiogVWvdGn9FoMwkuYX7N2Oo72aH
 htqYzlOEcpbR26a0vPLm0hPjZPzL90r+6TEiomU17Us2FrXQPiV6exxBH6Ldt+wJTduu8tQAAA
 A==
X-Change-ID: 20261126-fix-nv-cache-topup-9ab1fd829014
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Christoffer Dall <christoffer.dall@linaro.org>, 
 Jintack Lim <jintack.lim@linaro.org>, Leonardo Bras <leo.bras@arm.com>, 
 Wei-Lin Chang <weilin.chang@arm.com>, Yanan Wang <wangyanan55@huawei.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Usama Arif <usama.arif@linux.dev>, 
 ljs@kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4336; i=ljs@kernel.org;
 h=from:subject:message-id; bh=JX4vhZgYY/8ESPnWKBO7wfMj+B4G9plTxEuMqJe5Vuk=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIFd5zwjw1/XxqWc+nbu5Z2fw39BWJinPc7BI/x9mgEc
 x7ofqHfUcrCIMbFICumyPL8i/j+IJGweZ0X/N1g5rAygQxh4OIUgInIOTEybEr9zmgrmjrZdp3e
 AyOrl4cMP9atNbtzj73g6R1ZzfCck4wMPep7H+up/ju8ryXgTY8El8rxHadSBU4dD1mudI292fA
 GLwA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

The S2 user fault path tops up the MMU memcache (used for page table
pre-allocation as the point at which page tables are installed may not
allocate) except when:

* It's a permission fault AND
* dirty page logging is disabled AND
* pKVM is disabled

At which point it is assumed no page table will be allocated.

However this is not safe - if the mapping size differs from that at which
the permission fault was taken, we must install a new mapping, which may
require a page table. This can happen when:

* A guest hypervisor replaces a block in its own S2 with a table without
  issuing a TLBI (likely due to a bug) - the shadow S2 mapping size is
  clamped to that of the guest's S2, so the shadow block has to be
  collapsed.

* A guest hypervisor does issue the TLBI, but races with another vCPU
  which has already taken a permission fault on the shadow block.

* Nested virtualisation isn't in use at all, but the VMM replaces a THP
  with 64K hugetlb pages while a permission fault on it is in flight.

With the memcache empty, kvm_mmu_memory_cache_alloc() hits its
guest-triggerable WARN_ON(!nobjs) and falls back to a GFP_ATOMIC allocation
under mmu_lock, with a BUG_ON() if that fails.

Therefore, top up the memcache unconditionally. This is cheap, as the top
up does nothing if the cache already holds enough objects.

Note that dirty logging had a similar issue, addressed in
commit 56fd1fc526e6 ("KVM: arm64: Top up stage-2 memcache for dirty
logging faults").

Local testing with dirty logging disabled indicated no performance
impact.

kvm_page_table_test was modified to take 65,536 permission faults with
dirty logging disabled, and run on an Apple M2 with the kernel under test
running as an NV guest. The median time across ~70 runs was 1.059s without
this patch and 1.062s with it.

A control stage in the same runs, whose code this patch does not touch,
showed a similar level of variation so this is clearly within noise levels.

Fixes: 7d894834a305 ("KVM: arm64: Add usage of stage 2 fault lookup level in user_mem_abort()")
Fixes: fd276e71d1e7 ("KVM: arm64: nv: Handle shadow stage 2 page faults")
Cc: stable@vger.kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Leonardo Bras <leo.bras@arm.com>
---
v2:
* Switched to always topping up as per Usama.
* Got performance numbers as per Leo.
* Tweaked commit message to be more succinct.
* Retitled the patch as it is no longer NV-specific.
* Added a Fixes tag for the non-NV case, which predates NV support.

v1:
https://lore.kernel.org/r/20261126-fix-nv-cache-topup-v1-1-a22c936872fe@kernel.org
---
 arch/arm64/kvm/mmu.c | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index a0d4981ebb99..4ef32bedb327 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2248,28 +2248,15 @@ static int kvm_s2_fault_map(const struct kvm_s2_fault_desc *s2fd,
 static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 			  struct kvm_s2_fault_result *result)
 {
-	bool perm_fault = kvm_s2_fault_is_perm(s2fd);
 	struct kvm_s2_fault_vma_info s2vi = {};
 	enum kvm_pgtable_prot prot;
 	void *memcache;
 	int ret;
 
-	/*
-	 * Permission faults just need to update the existing leaf entry,
-	 * and so normally don't require allocations from the memcache. The
-	 * only exception to this is when dirty logging is enabled at runtime
-	 * and a fault needs to collapse a block entry into a table.
-	 * Under pKVM a permission fault can also collapse pages into a block,
-	 * which needs a fresh mapping object, and the hypervisor requires the
-	 * min-pages memcache even when the install allocates nothing.
-	 */
 	memcache = get_mmu_memcache(s2fd->vcpu);
-	if (!perm_fault || memslot_is_logging(s2fd->memslot) ||
-	    is_protected_kvm_enabled()) {
-		ret = topup_mmu_memcache(s2fd->mmu, memcache);
-		if (ret)
-			return ret;
-	}
+	ret = topup_mmu_memcache(s2fd->mmu, memcache);
+	if (ret)
+		return ret;
 
 	ret = kvm_s2_fault_pin_pfn(s2fd, &s2vi);
 	if (ret == -EHWPOISON) {

---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261126-fix-nv-cache-topup-9ab1fd829014

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

