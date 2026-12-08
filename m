Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727250;
	b=Xj8+hsS1pdJdZpa7GnlVu98jef0+43VCtLRTJtj2l2dX2lqQfta6MCzbo20Z2QCySGui
	 +lbY0UJ4jmMIe1hll6p2Z8K/gewQ4w9Lmyozp6bUjPIVLKqehniV9xoikzzHzi7Fk2UuN
	 Ha4VEtM3LVD2UXjlmsA3aDn0xem5Lbq6oAhcAar/32peLIyCUmYaW/PkIXl7HpPng6XkF
	 gZBtu2QM2jzwd9XxHhdG7ZNv5plvmYPdlsqb0LwOwvSqWFwi/zwr25+p6PF+V4D6zkFW7
	 5eTSRVvbjoBYEcJL0ZP7zAaYyxQEBVHaPD/ckyA/QQ7FCKCw6TOg2ADvMub1lEABN0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727250;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Cgvh1cTTiLzW7HpNBkaJBRU7BU20Eerq/kFLGCKWmzA=;
	b=NSJ6fu2gtPWDmOPlgnOCZWfpV9DborgkoPTbSnAY6/U8XImvsfd5QkqHmxAqeel2NuMA
	 9hov95zdbunsxB8d2AIuo6UnHlAGCmwOo9lJfMKHJ8w44WFISi+955k5OUFO/KiWH1eme
	 snHdDfNvOn9SXw/ODcu2FVku4yGO4ZW1MaCsz9OAqR55vZQRcz1CnqpYkk6tigBui1I9o
	 rdaa0W9cZBT9AuntwibWBp2inLxy/mBqQMguA0SnqQxLSJOqf85QRmgYd2dH3SpubNsVa
	 rVW1/gAj8T1MqZdEwpn7SaUI3zHxUONMzWHI+pGljrpFeqZgDwNvA5XXXEemqj5Fl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yenv0iou;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C9B8606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 10:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yenv0iou
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9D5121476;
	Tue,  8 Dec 2026 02:54:04 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3C8343F86F;
	Tue,  8 Dec 2026 02:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796727247; bh=Qlh6n3koUQKl0HjHV5VE7JcNSbNSRsvseKnQGOdPynY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Yenv0iouXJ9DO5PTQJ1nBFBWtvJvNuXl9CePco6OSiaVLIor4POrgFYyWM4OY0Uf0
	 HjO1QYJ98i4VvXBgOJcAAWhgp75PDPagJaa6cmr4BHeluqDfrfVJz5iJ8AlITVl/tH
	 KGJkIaUXhrOL4cQo+/jIIClRGqNXi1DhavowWFXE=
Date: Tue, 8 Dec 2026 10:53:55 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] KVM: arm64: nv: Remove unmapped guest stage-2
 mapping entries
Message-ID: <bbkmswyluqtjcnmxgozbrmkz2f74vpxymfs52ouemncdgag2mo@hrehcmfew2l4>
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-2-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202001335.2306714-2-coltonlewis@google.com>

On Wed, Dec 02, 2026 at 12:13:34AM +0000, Colton Lewis wrote:
> kvm_pgtable_stage2_unmap_tracked() can be called with a size smaller than
> a tracked block mapping (for example, from a TLBI RIPAS2E1IS range or a
> TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block).
> kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
> page table, but kvm_remove_guest_s2_mappings() only removes tracking
> entries fully enclosed by the unmap range, leaving a stale
> kvm_guest_s2_mapping entry behind in guest_s2_mappings.
> 
> Partially overlapping entries cannot be removed unconditionally, because
> the tracked range may instead contain smaller page mappings in a child
> table (such as under dirty logging) that remain valid outside the
> unmapped range.
> 
> On a partial overlap, look up nested_start in the shadow page table with
> kvm_pgtable_get_leaf() and remove the tracking entry when no valid PTE or
> child table remains at its tracked granule size (!kvm_pte_valid(pte) &&
> kvm_granule_size(level) >= map_size). Since kvm_pgtable_stage2_unmap()
> has already unlinked any empty child tables, a single lookup at
> nested_start is enough to tell whether the entire tracked range is empty.
> 
> Fixes: 5491980c1a41 ("KVM: arm64: nv: Track guest stage-2 mapping removal")
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/kvm/nested.c | 37 ++++++++++++++++++++++++++++++++-----
>  1 file changed, 32 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 78d5b18dbd2d6..3dcf2ea54873e 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -928,6 +928,27 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
>  	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
>  }
>  
> +/*
> + * Each tracked range [nested_start, nested_start + map_size - 1] is aligned
> + * to one host stage-2 granule. After kvm_pgtable_stage2_unmap() unlinks any
> + * empty child tables, an invalid leaf at or above that granule level means
> + * neither a block mapping nor a child table remains in the tracked range.
> + */
> +static bool guest_s2_mapping_unmapped(struct kvm_s2_mmu *mmu,
> +				      gpa_t nested_start, size_t map_size)
> +{
> +	kvm_pte_t pte;
> +	s8 level;
> +
> +	if (!mmu->pgt)
> +		return true;
> +
> +	if (kvm_pgtable_get_leaf(mmu->pgt, nested_start, &pte, &level, 0))
> +		return false;
> +
> +	return !kvm_pte_valid(pte) && kvm_granule_size(level) >= map_size;

Nice, I did not recognize we can check the level returned from the walk
while considering this method.

> +}
> +
>  void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
>  				  size_t size)
>  {
> @@ -944,18 +965,24 @@ void kvm_remove_guest_s2_mappings(struct kvm_s2_mmu *mmu, gpa_t nipa,
>  
>  	node = interval_tree_iter_first(&mmu->guest_s2_mappings, nipa, nipa_end);
>  	while (node) {
> -		unsigned long nested_start;
> +		unsigned long nested_start, nested_end;
> +		size_t map_size;
>  
>  		next = interval_tree_iter_next(node, nipa, nipa_end);
>  		mapping = container_of(node, struct kvm_guest_s2_mapping,
>  				       nested);
>  		/*
> -		 * Tracking must be conservative on removal, only remove
> -		 * mappings that are within the unmap range.
> +		 * Remove the tracking entry if it is fully enclosed by the
> +		 * unmap range, or if a partial unmap left no shadow mappings
> +		 * anywhere in its tracked range.
>  		 */
>  		nested_start = s2_mapping_to_nested_start(mapping);
> -		if (nipa <= nested_start && nipa_end >= mapping->nested.last) {
> -			interval_tree_remove(&mapping->nested, &mmu->guest_s2_mappings);
> +		nested_end = mapping->nested.last;
> +		map_size = nested_end - nested_start + 1;
> +		if ((nipa <= nested_start && nipa_end >= nested_end) ||
> +		    guest_s2_mapping_unmapped(mmu, nested_start, map_size)) {
> +			interval_tree_remove(&mapping->nested,
> +					     &mmu->guest_s2_mappings);
>  			interval_tree_remove(&mapping->canonical,
>  					     &kvm->arch.mmu.guest_s2_mappings);
>  			kfree(mapping);
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 

Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>

Thanks,
Wei-Lin Chang

