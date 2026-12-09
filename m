Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838340;
	b=EtSKJNcAooJL7qD7qdMkQQMrugD4wJ4ysDMWTDo3Bs0ggeO9vrq5+Ec9roxaTvtddhzC
	 rEPUhCuXJp5zSMMzOUqLBLhsLRKC+ufgC01SR8Hu95SP+M6alhFN5do6Fe7pGJCUsqhBz
	 IUtfRIykxSsWjyYDNXjf9XDXg0IPqk1wy/6tobR7T8cWpyaHiwutwmTDXPnMfKqX6QkoA
	 8lKEZQNZAyLkG9Ug22pLuHStcMafjnwQOo4C9cHhgXLBgwzsS1CdY7eTfkoCWOfaeVPLr
	 XBiC/eo6NE97EU/bJRklUrbxmMAdVgsI40MvLULdgUiurgzo+aLvF4bY0p+lgaRA84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838340;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=9a6TLAPAUNabB1gDoeyhoTxF+zKU4fIQHKVBZC3cIE4=;
	b=QxOgt+G7UJ3UCZI26gkHM5yuD2CZM0ydl6D7ORasrK+fNVTFPzIy90oiDSyDacYv9vy7
	 iKHt/HuqxHehPfqQnaCP6jA/99jcqrVBF/D/udKqxIkW2UNnzRKql8OcVZBtgUP9MAPtZ
	 mceGLv87WzKNFx1UEys4e0xK3MUVeZbqZr0AQOsG+oQjkhJRjBlJ5hYIjMWkZZsy8TBgk
	 roue7NtvQJHMCreq85NJcI8s5zq8GuM35TMi4Xb6SvPchpjIAiqQ/FXoG2I1Ujxj6exQf
	 RlsyqCWV/3Hn9mjtyXkdKpXDOpcPS3z7WCYcziXdSa2WZ0iuZv/Eo82Rt5LKA8Q7ZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Qv4OhM9G;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35200606A31A;
	Wed,  9 Dec 2026 17:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35200606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Qv4OhM9G
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8C6751476;
	Wed,  9 Dec 2026 09:45:36 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7C3303F632;
	Wed,  9 Dec 2026 09:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796838339; bh=6btyG3z8mbxK23rpEIHl6AZIzqDbGbyCS198Vu0x67o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Qv4OhM9Gs22Tx3XfC7je23oTmyVK/qwJ96ZK5ne6JH59SL6RQcclZmDAL0K1vKGQm
	 y7VOs9dUT+ajbGSuio4qeueVsLF6TUGsmAKf0Dx+9fZEoV0hC3A4322irQmJ04pTfh
	 1W2NuHQ7rRbyeTtbFmQ992BOnwhJdO5p/6nmBqu4=
From: Leonardo Bras <leo.bras@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Leonardo Bras <leo.bras@arm.com>,
	kvmarm@lists.linux.dev,
	Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [RFC PATCH 1/1] KVM: arm64: nv: TLBI shadow stage2 after write-protection
Date: Wed,  9 Dec 2026 17:45:36 +0000
Message-ID: <axmTwDJb7r8XlKhH@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-259306@kernel.org>
References: <20261209172720.3677984-2-leo.bras@arm.com> <sashiko-outbox-259306@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 05:40:52PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: unbatched broadcast TLBI storm in
>   kvm_nested_s2_wp()
> --
> 
> commit b65025529d47b35e0202bcfc97fdb62166919d47
> Author: Leonardo Bras <leo.bras@arm.com>
> 
> KVM: arm64: nv: TLBI shadow stage2 after write-protection
> 
> This commit calls __kvm_tlb_flush_vmid() for each valid shadow stage-2 MMU
> in kvm_nested_s2_wp() after write-protecting its mappings.
> 
> > diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> > index 4d83281a7a28b..5c7c3b4fc6ecd 100644
> > --- a/arch/arm64/kvm/nested.c
> > +++ b/arch/arm64/kvm/nested.c
> > @@ -1371,8 +1371,10 @@ void kvm_nested_s2_wp(struct kvm *kvm)
> >  	for (i = 0; i < kvm->arch.nested_mmus_size; i++) {
> >  		struct kvm_s2_mmu *mmu = kvm->arch.nested_mmus[i];
> >  
> > -		if (kvm_s2_mmu_valid(mmu))
> > +		if (kvm_s2_mmu_valid(mmu)) {
> >  			kvm_stage2_wp_range(mmu, 0, kvm_phys_size(mmu));
> > +			__kvm_tlb_flush_vmid(mmu);
> > +		}
> >  	}
> 
> [Severity: Medium]
> Can calling __kvm_tlb_flush_vmid() inside kvm_nested_s2_wp() cause an
> unbatched broadcast TLB shootdown storm during dirty logging?
> 
> kvm_clear_dirty_log_protect() calls
> kvm_arch_mmu_enable_log_dirty_pt_masked() -> kvm_nested_s2_wp() once per
> non-zero 64-page bitmap word while holding kvm->mmu_lock for write, deferring
> the remote TLB flush until after unlocking.
> 
> Each __kvm_tlb_flush_vmid() disables local IRQs and broadcasts a synchronous
> vmalls12e1is invalidation for every valid shadow MMU.  Over many dirty words,
> this repeatedly wipes L2 TLBs while holding kvm->mmu_lock for write, starving
> concurrent vCPU faults and hurting L2 throughput and migration convergence.
> 
> Meanwhile, kvm_vm_flush_remote_tlbs() and kvm_vm_flush_remote_tlbs_range()
> only flush &kvm->arch.mmu.  Flushing the shadow stage-2 MMUs in the remote TLB
> flush path outside kvm->mmu_lock would batch the invalidations and keep those
> helpers complete for nested VMs.

Right,
Will resend with a new routine doing the tlbi for every nested mmu after 
releasing the lock.

Thanks!
Leo
