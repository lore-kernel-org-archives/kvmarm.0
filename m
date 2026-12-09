Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838545;
	b=UqXwfLMu490j/Ba1nxzGa0eDuAjbYEOnTHWdpxSei0BHeudPLeHSL854RKhIfgtUy3Dm
	 nbiV+WDqFdNlsmp4zEdzVhnKfdXscIzvs7d/cxeUp7QO+S/cWplm0oBY0yzG5tz73UuHI
	 goYSecXzW+9X1DIg0G7FY7SS6qsFmIuWcYeMim5iWJt8vbHOlMW7RMNqCx2mphXasdGBW
	 J+fCZ/5GJ/nLDPBOoOg/V2FKD35sESpRzsmd+KoANviW7XoRj+rVe7A9X4uET7RatDJFJ
	 U4RzNQorq55Vq/30v3OZA1wqow7mPdaBmyyP2b92Y7z0T1RdwbD3HnT5kYvumo96szg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838545;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Nv09/SR2O+jN+WuGN9OIZPl+V3VZNA8C7WXfi1/vBc4=;
	b=KyGcejEvyr1RgIRhNdKXEQabaRytYWmulVf/ZUpnLZ+XKgJCFOBLDIZgKeGyVXq+UL7D
	 fo6ElvlcmY60VEphJ2V+TJZPyLUzHFUQj5GqYOUkbh9P0n30aNlHyjRItxCfPCNZVmmWp
	 t0M3VC6gd3BtYjvjA8c3zoNiZL7RtMEGwYpZy28Ae49BLTwHHMbqzqeqf8n7mUasa9SsD
	 ATaaZn+DPjUzRG8aBwqQ5F/VhEaXn5Syl02Xsk10ZSwrSloa9g7KsQEhlNnWtE/NVwwD4
	 vDkUJHLKM794/KzOn1CmhsXW6fDMNKm/hMuE0g3eIGbjEyDS/CLiD9TdvGDrpUqH/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eWlekov3;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E596606A31D;
	Wed,  9 Dec 2026 17:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E596606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eWlekov3
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BAF611476;
	Wed,  9 Dec 2026 09:49:01 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B421D3F632;
	Wed,  9 Dec 2026 09:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796838544; bh=kDVAv2fh3eIV9qLvtaEQInUgVQGiJYtCrGGTL7jlduM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eWlekov3GEWgQF28ATUSRfMh0ITZFIAhuiCTAZhmQ6VtHlzSmKb3prO9CeH7I2cVN
	 vgdQpLKJQ7LGIGCmc5ZRTxYyWMJii3hGB86TJgkxjjIOISjbBBTAOualCU09DLeU3h
	 adWZEnQrpxGmwtAO21k0MoSLqpLw7ZAsM8Sqm6i8=
Date: Wed, 9 Dec 2026 17:48:55 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: sashiko-reviews@lists.linux.dev, Colton Lewis <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
Message-ID: <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-3-coltonlewis@google.com>
 <sashiko-outbox-257655@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257655@kernel.org>

On Tue, Dec 08, 2026 at 11:23:35PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: arm64: O(N) spinlock scan in guest_s2_mapping_exists()
> --
> 
> commit 356bced7199347ab4c3a1c05e3fa2e0eb32b6690
> Author: Colton Lewis <coltonlewis@google.com>
> 
> KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
> 
> This commit checks mmu->guest_s2_mappings under guest_s2_tracking_lock in
> kvm_record_guest_s2_mapping() and frees the new entry if an identical
> nested and canonical IPA mapping is already tracked.
> 
> > diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> > index 3dcf2ea54873e..29ca039a90e9c 100644
> > --- a/arch/arm64/kvm/nested.c
> > +++ b/arch/arm64/kvm/nested.c
> > @@ -904,6 +904,30 @@ static unsigned long s2_mapping_to_nested_start(struct kvm_guest_s2_mapping *map
> >  	return mapping->nested.start & ~S2_MMU_IDX_MASK;
> >  }
> >  
> > +static bool guest_s2_mapping_exists(struct kvm_s2_mmu *mmu,
> > +				    struct kvm_guest_s2_mapping *mapping)
> > +{
> > +	struct interval_tree_node *node;
> > +
> > +	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
> > +					     mapping->nested.start,
> > +					     mapping->nested.start);
> > +	     node;
> > +	     node = interval_tree_iter_next(node, mapping->nested.start,
> > +					    mapping->nested.start)) {
> > +		struct kvm_guest_s2_mapping *curr;
> > +
> > +		curr = container_of(node, struct kvm_guest_s2_mapping, nested);
> > +		if (curr->nested.start == mapping->nested.start &&
> > +		    curr->nested.last == mapping->nested.last &&
> > +		    curr->canonical.start == mapping->canonical.start &&
> > +		    curr->canonical.last == mapping->canonical.last)
> > +			return true;
> > +	}
> > +
> > +	return false;
> > +}
> > +
> >  void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
> >  				 gpa_t nested_ipa, size_t map_size,
> >  				 struct kvm_guest_s2_mapping *mapping)
> > @@ -924,6 +948,11 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
> >  	tag_s2_mapping_mmu(mapping, mmu);
> >  
> >  	guard(spinlock)(&kvm->arch.guest_s2_tracking_lock);
> > +	if (guest_s2_mapping_exists(mmu, mapping)) {
> > +		kfree(mapping);
> > +		return;
> > +	}
> > +
> >  	interval_tree_insert(&mapping->nested, &mmu->guest_s2_mappings);
> >  	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
> >  }
> 
> [Severity: High]
> Can guest_s2_mapping_exists() turn kvm_record_guest_s2_mapping() into an
> O(N) scan under guest_s2_tracking_lock?
> 
> Without issuing a TLBI, an L1 guest can alternate nested_ipa 0 between a
> 2MB read-only block and a 4KB writable page backed by distinct canonical
> IPAs. On the L2 write fault, kvm_s2_fault_map() breaks the 2MB block into
> an L3 table and records the 4KB entry without pruning prior ones.

Tough... Yes this can theorectically happen and accumulate many stale
interval tree entries and slow down the linear scan.

So either we take the potentially O(N) scan, or allow identical entries
to be inserted. Both are not perfect, but other than these options I
can't think of other ways to deal with this unfortunately.

All this originates from the fact that we don't know what happens in
kvm_pgtable_stage2_map() e.g. whether some leaves got overwritten, or a
block got split, or someone else raced with us by writting a PTE first,
etc.

Thanks,
Wei-Lin Chang

> 
> Restoring the 2MB block in L1 and faulting at 0x1000 makes
> stage2_map_walk_table_pre() collapse the L3 table back into a 2MB block
> without removing the 4KB entry. Repeating this across distinct canonical
> IPAs accumulates up to VM_RAM_SIZE / PAGE_SIZE entries at nested.start.
> 
> Each subsequent fault at that nested IPA then linearly walks all N entries
> while holding guest_s2_tracking_lock and read-locking kvm->mmu_lock,
> allowing an untrusted guest to stall host CPUs and starve host MMU
> notifiers waiting for write_lock(&kvm->mmu_lock).
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208230353.1005512-1-coltonlewis@google.com?part=2
