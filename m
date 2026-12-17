Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522412;
	b=u3ImdfjH3WZfqiJTYuk4b3AUERRcIna7bYXfN7IxUS+7QqgKmsc5TM/t6TFDwvRS9ook
	 NoFo9RPq1Wsknc34ThJlxU+TXpEKBgxq+fosevtU5Lr+0F5SUGjOEM9FLiaK/LwuEkc13
	 tYOPoxeKnDPyD5RutJOhqc480W6VYv+E3mddR3tGyGy6XySog1BveT5z7+tOPEjuOTrtq
	 VShIoSM6O7vBIhHx4A/Xy/iT6irtzXwr+fDTNYOMra7qSCm0zgD2OR5C/HVp5aRor321E
	 gGe9LHdO9pNYXn/mPgbzHHeKQGXKuRzzTachW6200vyetfRq1dc7kGlhrSz6ZHczOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522412;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FK18YpSCIaCj7HL5dK59poCRRSuARfsZEDDKzKqt218=;
	b=DSAaCxEYSXCKDaN8/FOqK7WlNFAlmib4VyAGhUUDXhFIy36MFMIhlieY3Umgxuymh/NG
	 WljZKy9vB4BiLaMZzBnRc6+EfoSj8z5ChTjF0CJ8LcWj0lwMqyzRM7XvXdVucmT0YDwWg
	 BuF2oQMFliNug5Kwi77rWhkHJ7nTcD6LaWKR9lrcjxI0plWBC8khiLCTRfR1uktkqt1/S
	 GqbyWTmCyGjU7jff730ojstCrPbrWc5T8qUxbp8VdXV3LAYMiXaVgxwXzKyIgywoDGyFh
	 8Z16Hqcy8A2DWj2lTITx9/65iW/JlRZIju3ZoDO26uWfNzxCYzRYad4DvgxbjSIJ2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lKZYHTWA;
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4648D606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 15:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4648D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lKZYHTWA
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=L61p5YYByropaeWyOVLV7p3l4mvSNIiZy0nC1bfajVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797522409; v=1; x=1798127209;
 b=lKZYHTWABMNNorGKXMWZaqHmkUf8+3BwkObSkGBLRnGumW7G8ga7v62YJ4AlAuLW2sKd94lr
 Dhzhs1v7FDQaqEjI2wAXMcbtBM1EAgDwOW9CDimSz7GVhKXRUjv+WmJigj7QpiSm/NisklJgFpy
 PEHmBYsKCEAJW4oY8HO3GrO4=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by mta12.migadu.com with ESMTPS id 3de87fd29f408230;
	Thu, 17 Dec 2026 15:46:49 +0000
X-Mizu-Trace-ID: 3de87fd29f408230
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: sashiko-bot@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>,
	kvmarm@lists.linux.dev,
	"Oliver Upton" <oupton@kernel.org>,
	"Marc Zyngier" <maz@kernel.org>
Subject: Re: [PATCH v4] KVM: arm64: Size the stage-2 memcaches from the IPA limit
Date: Thu, 17 Dec 2026 07:46:43 -0800
Message-ID: <20261217154646.2403221-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275582@kernel.org>
References: 
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 15:40:14 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: arm64: topup_mmu_memcache() capacity shrink exposes empty
>   memcache
> --
> 
> commit ffa51db4ab8c0b85d4a6bf965f0abec4661e636c
> Author: Usama Arif <usama.arif@linux.dev>
> 
> KVM: arm64: Size the stage-2 memcaches from the IPA limit
> 
> This commit reduces the non-pKVM stage-2 memcache capacity from 40 to the
> number of pages needed for one mapping at the host IPA limit, and moves
> the two-level minimum from kvm_get_vtcr() into stage2_pgtable_levels().
> 
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > index b80e60157461b..6c6679fe6caba 100644
> > --- a/arch/arm64/kvm/mmu.c
> > +++ b/arch/arm64/kvm/mmu.c
> 
> [ ... ]
> 
> > @@ -1664,7 +1674,8 @@ static int topup_mmu_memcache(struct kvm_s2_mmu *mmu, void *memcache)
> >  	int min_pages = kvm_mmu_cache_min_pages(mmu);
> >  
> >  	if (!is_protected_kvm_enabled())
> > -		return kvm_mmu_topup_memory_cache(memcache, min_pages);
> > +		return __kvm_mmu_topup_memory_cache(memcache, kvm_mmu_cache_capacity(),
> > +						    min_pages);
> >  
> >  	return topup_hyp_memcache(memcache, min_pages);
> >  }
> 
> [Severity: High]
> Can shrinking the vCPU memcache capacity here leave user_mem_abort()
> allocating from an empty memcache on permission faults?
> 
> With capacity set to stage2_pgtable_levels(get_kvm_ipa_limit()) - 1, one
> full-depth translation fault drains mc->nobjs to 0.  Commit "KVM: arm64:
> Unconditionally top up the mmu memcache on user fault" is not in this tree,
> so user_mem_abort() still skips topup_mmu_memcache() on permission faults.

Right, this patch depends on that fix, as the note below the --- says.
Oliver has applied it to kvmarm/next (26b03dc17fbf), so this patch goes
on top of it.

The empty memcache isn't new: with 40 pages a permission fault can
already find it empty, which is why that fix has Fixes: tags and
Cc: stable. A smaller capacity only makes it easier to hit.

> 
> In nested virtualization, if L1 replaces a read-only PMD_SIZE block in its
> guest stage-2 with a PAGE_SIZE writable mapping without a TLB flush, an L2
> write takes a level-2 permission fault.  kvm_s2_fault_map() then calls
> kvm_pgtable_stage2_map() -> stage2_map_walk_leaf() with mc->nobjs = 0.
> 
> kvm_mmu_memory_cache_alloc() then hits WARN_ON(!mc->nobjs), falls back to
> a GFP_ATOMIC | __GFP_ACCOUNT allocation under kvm->mmu_lock, and panics
> the host with BUG_ON(!p) if that allocation fails.  The prerequisite
> unconditional top-up patch needs to precede this change.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261217152521.806062-1-usama.arif@linux.dev?part=1
> 
