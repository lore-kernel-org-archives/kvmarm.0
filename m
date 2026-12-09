Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827263;
	b=IfRmi3w++k3kiC3COL8RIrjW400kxyxK/cSo4wvwD40+sPSpxS50cjWjf/5ZvKiVi3/a
	 lro/DTZI26vN+K8au6JUbD4u+jeizf73SjbDw0DwIKVyw3r7fY3zWNspkv00Qzv+8JqQh
	 LZvzR4j0FN6rmZ/OcmRUyByeI5fbl2HXEARk6A0ErDIG0AFYL4JZuICBgj5qtq9rMht/A
	 V5lj5gGk1cGx2ou40ByWqtR/rL86ysE4NlhfnH1beMZF3YTuCnyqQmfjWoZV8SreXcVNf
	 ReUGHGhuBNG2wtHP2tQjDnobNPYUc+xDUjyX8WXoN73e0Q7P7ANf/lK9vl5IYYKBUcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827263;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xhVuo21L9B85NdLgxKbMcKhWn6pmpd/QnrGtU33NZOk=;
	b=J4GqubGruuoUZ30K1zdpMEcqLxVmhFe/LKE9MhkueDTMawMceSa0nZ+DJ1wXTabXJi9l
	 c1DIoeuaOOCE4r1MrudRyebki6lEtS8kyvr6ZLg2u3G/XLuy529CqAH1ZZdowGMe2qiV5
	 uEUGDhvimO3aizjSMhvwa9eyaM64caDJ15ryRtmEYsDcltj9Y9B4sptKDDua5HK+IQfXq
	 XZ57zXr82H7qL5rq2m7zY3en1+e/76+4nqmN7Htz/APi/+6sM4pUwN8q1oawXm4Q1T653
	 Z5LO6RVmwo9AYED/VtC71m4fcf7SzirNn3cYq0J/RaAk5Ens/W+IYu5QhOovBRjj58w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXMjaGr0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4679D606A31D;
	Wed,  9 Dec 2026 14:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXMjaGr0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C4A1F00A06;
	Wed,  9 Dec 2026 14:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827263;
	bh=xhVuo21L9B85NdLgxKbMcKhWn6pmpd/QnrGtU33NZOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SXMjaGr0vGuX+v2ywhjWq13mFPpWtBQ+HAMKplB/DJOXkPu41xk7RrylNBLbx08cR
	 UgdJT7aOSbXoObICFNhppUCbrfk1wXp2zmskrFNwe7cfnxDUn5fswE42aH9sKiHNPS
	 z6VRhvQ1XGnegc3+ewUnbr/z2EL6r2tuUArtKC9CZ/jeXyfleZFNio64oNBlx7+y3D
	 Ise0rVtGunl2fcG1uoZ2zcAWGrNik8zbSynkLhrz+vWKWXNC6/KNsr2PmJxxG1RF+i
	 9t6g+2AjOifa9HhgdRT8/Q2s4JYeQgf+X65DxkJO8YnxoiReyCqd54q3UoA4jpWvQ3
	 BxixGyYOIuMNw==
Date: Wed, 9 Dec 2026 14:40:56 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jing Zhang <jingzhangos@google.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Fuad Tabba <tabba@google.com>, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid
 VTCR_EL2
Message-ID: <axlmAlb8ILqZKDph@gremlin>
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev>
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
In-Reply-To: <20260928152507.2116110-3-fuad.tabba@linux.dev>

On Mon, Sep 28, 2026 at 04:24:59PM +0100, Fuad Tabba wrote:
> Before walking an L1 guest's stage-2 tables, KVM checks the starting
> level in VTCR_EL2.SL0 and the IPA size from T0SZ against the granule
> and PA size, and sets a stage-2 level 0 Translation fault when either
> is invalid. The check also WARNs, so an L1 guest that programs an
> invalid VTCR_EL2 triggers the WARN on every walk.
>
> Drop the WARN.
>
> Fixes: 61e30b9eef7ff ("KVM: arm64: nv: Implement nested Stage-2 page table walk logic")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Hey Fuad,

I can trigger this WARN_ON() locally on my M2 mac by running local test code
which, in a nested guest, writes to its VNCR-virtualised VTCR_EL2 with TG0 =
0b00 (4K), SL0 = 0b10 (level 0), T0SZ = 16, on a host with pa_max 36, then runs
a guest of its own.

On the first S2 fault this makes check_base_s2_limits() fail which triggers
the warning.

Since this is guest-controlled, it shouldn't be producing a host kernel
warning.

I think Mark said he wanted you to split this up, but since this is easily
repro, could you possibly prioritise this one and send it out separately as
a single fixup at least to address this since it's quite easily repro?

Feel free to add:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

To it.

Thanks!

> ---
>  arch/arm64/kvm/nested.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 3c4fc566eafc6..98c1f8c193319 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -279,7 +279,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
>  		return -EFAULT;
>
>  	ret = check_base_s2_limits(vcpu, wi, level, input_size, stride);
> -	if (WARN_ON(ret)) {
> +	if (ret) {
>  		out->esr = compute_fsc(0, ESR_ELx_FSC_FAULT);
>  		return ret;
>  	}
> --
> 2.39.5
>
>

--
Cheers, Lorenzo
