Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056156;
	b=b9Zf7Wc297nBvQoGts78rg7s8OKpKLomPlxlD9XTVCtvlVzxwIl+DU1grzRWjhyEBfRS
	 uS3L4x+Y1dSBKTsk8yPGJEPZ96KoxrYIU1u/GjTk+P5mlDas3VE6yr7urdp0hdDL7eUdG
	 yaT/+VISBNAiJ4gcAq+Kk2iEeag268yts90eeV7giORUe5WcKLI7euRnbkRRxv5CDsHJa
	 qZz+fOjoZSqY/dA1Nm3DwLeLNf7m0EY/erBjcex3Z3Ytt77y7iVAC4+vY0iHeqVTy30ve
	 BWMBCPsZLprymisw1wGvbh589DF1gvbYs5zpZi3Joj+7L+u1ttfqNx9L9PaAn7xY6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056156;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iZCPabD8NARQ6Mj49Exx622MAipxYG3eE4SN/oGyeC4=;
	b=Qemp4jxuk4rtGSDfKoQkdpgLKHkJI9IBM2aakwRhDhM31BfoX3aCfgRfUMZhywwiizGg
	 NpcwNZbJHmw/tGpFeeIHO3nJcu9GCKsFqag9v97oHfMdKuzZBaxg23Qgjs4eeW25uOeRc
	 NJn2c9Yhk8ierlkcU8CSyJFYobj/b6ccQU12uKGvTrIirZ4YJwuHt/OF6xD9m24eoNPsQ
	 xlyUxaQvO/0xV59MilHGSsQwdegIOEqU11j5UN6S/CNwEIuCaCNDHEFnX1/HbLyAUkhS3
	 rmIFxHNhPYm7f6D5KfWIe7ojnFepCellQ2s91ogJneiL7zVafWPrLj9Cg8SBxJPFwFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9Oa6ESX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D46C606A31A;
	Wed, 23 Dec 2026 20:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9Oa6ESX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9966F1F000D9;
	Wed, 23 Dec 2026 20:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056155;
	bh=iZCPabD8NARQ6Mj49Exx622MAipxYG3eE4SN/oGyeC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S9Oa6ESXK99wKa/TdHAejdcJEJFPDdjRwUMUaNExJdBVu8Atwwcm5PTfkKb84mvu6
	 cdgQ9cNtzS9m1IH8univ97YvD/rnnjSiJzGrQ1nyMd+181ZXw/6gtdTtAZKqXzJBZ4
	 sUGHX8TAZW/ymJ++T65bQjshoIf24G2LpFdUO2RQlmkkXaHZ0DURpX/X9lJqEO2vJz
	 nn+jL004cHUc8QAQIMDly+zkQFUH5nuUFko+7TVqW2x8PYUrH0SotG5PDV3tFtRg9y
	 khf0I3ko1G0c1hPQH8SnjKxQUQJrvLmonwQ4fxRM9+FaiqGw3OKt+bRerhBgWkf+Oc
	 rJyGTBauWOR+w==
Date: Wed, 23 Dec 2026 12:02:34 -0800
From: Oliver Upton <oupton@kernel.org>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 2/5] KVM: arm64: vgic: Don't lower max_vcpus when
 kvm_vgic_create() fails
Message-ID: <aywo2nSprwVmuhoS@kernel.org>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>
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
In-Reply-To: <20261218-vgic-setup-v1-2-b4fac7ab895f@pereq.eu>

Hi Dan,

On Fri, Dec 18, 2026 at 02:21:04PM +0300, Dan Carpenter wrote:
> The kvm_vgic_create() function updates kvm->max_vcpus at the start
> of the function but doesn't reset it back to the original value on
> any error paths.

<snip>

> I'm going to go out on a limb here and say that I suspect most VMMs
> will give up if KVM_CREATE_DEVICE fails instead of continuing to try
> use the bogus VM.  Thus, this has very limited impact on real life.
> However our internal model is a special kind of stupid and will keep
> doing stuff.  ;)

</snip>

This is useful context for review but I'd leave it out of the changelog.

Thanks,
Oliver

> Delay setting the ->max_vcpus until the end of the function.
> 
> Fixes: 3caa2d8c3b2d ("arm/arm64: KVM: make the maximum number of vCPUs a per-VM value")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  arch/arm64/kvm/vgic/vgic-init.c | 13 ++++++++-----
>  1 file changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
> index 7050e274b742..4af558a20751 100644
> --- a/arch/arm64/kvm/vgic/vgic-init.c
> +++ b/arch/arm64/kvm/vgic/vgic-init.c
> @@ -72,6 +72,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  {
>  	struct kvm_vcpu *vcpu;
>  	unsigned long i;
> +	int max_vcpus;
>  	int ret;
>  
>  	/*
> @@ -130,15 +131,16 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  		goto out_unlock;
>  	ret = 0;
>  
> +	max_vcpus = kvm->max_vcpus;
>  	switch (type) {
>  	case KVM_DEV_TYPE_ARM_VGIC_V2:
> -		kvm->max_vcpus = VGIC_V2_MAX_CPUS;
> +		max_vcpus = VGIC_V2_MAX_CPUS;
>  		break;
>  	case KVM_DEV_TYPE_ARM_VGIC_V3:
> -		kvm->max_vcpus = VGIC_V3_MAX_CPUS;
> +		max_vcpus = VGIC_V3_MAX_CPUS;
>  		break;
>  	case KVM_DEV_TYPE_ARM_VGIC_V5:
> -		kvm->max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
> +		max_vcpus = kvm_vgic_global_state.max_gicv5_vcpus;
>  		break;
>  	}
>  
> @@ -149,13 +151,13 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  	 * creates them.
>  	 */
>  	kvm_for_each_vcpu(i, vcpu, kvm) {
> -		if (vcpu->vcpu_id >= kvm->max_vcpus) {
> +		if (vcpu->vcpu_id >= max_vcpus) {
>  			ret = -E2BIG;
>  			goto out_unlock;
>  		}
>  	}
>  
> -	if (atomic_read(&kvm->online_vcpus) > kvm->max_vcpus) {
> +	if (atomic_read(&kvm->online_vcpus) > max_vcpus) {
>  		ret = -E2BIG;
>  		goto out_unlock;
>  	}
> @@ -219,6 +221,7 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>  		kvm_timer_init_vm(kvm);
>  	}
>  
> +	kvm->max_vcpus = max_vcpus;
>  	goto out_unlock;
>  
>  out_free_private_irqs:
> 
> -- 
> 2.53.0
> 
