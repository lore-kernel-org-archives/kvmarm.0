Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173685;
	b=vZ5tknDlyvr8+fffwZejPh3XAIJpq0+ShK+IOYHm/9LZR8JGwtRsd4JC9YVwU9HAsMLW
	 UPpHT+sEg0nh7MD7maqt2g0rhaRdtJyB2h9K9FNx5FF9SAnb2NPkvphKZsovufAgm1oFH
	 StqU7QyOChCZEK2qYeKuZMZ+b7uWLefkYOXLClpA1VrRwpD39vjXH/ZA7K/t/rWg9tpAJ
	 kHoHcJHF6+C34ts/VFvBA/DYkBVsK6dOMY3fV6bnnz9SizchDpFxvT7a5+e8DbFU1cvFn
	 FKcBJ9SRVqpmNBCw5RYGC8GOnuLlEJ14wLDv1s/OTsOw09nA+PBBjeTM83C5Nxb3I7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173685;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+RJmWhDhsVp+dARFm2Li7RnXWeem0OafcN1suYSrX3Y=;
	b=eaXkl2rzEQaFrNms7eZFgtRN70wNz/bnLNW2DhlXKAzTvj9U51RFja/PgVpFeLA7MZKq
	 00dtnOIccMabbzP+ab/ZnQBnJ9qRLDOSFKyEULsSDPbOQEZM+ffffyKN+FmigMs3nzf66
	 AwR3wOevIoONJsRG1vVZ6vpfiEToc0ywt94UCOUC4vSVnbdvxIFKZ3aiC85FJ+A5iikcE
	 NVTZcaFHadO1JI5ZrRBLZMrOtxkc/CPqROifpPJaTqQhJO6ojdcCzWZGOG/Qg4T6lOQqc
	 SKNyCap0T1/BXMJUUP4eb0YbeNbCmxSXV6/40sg8t76WPyR++Z9UpP0vBhnuxlM00LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYXJgZCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15435606A322;
	Wed,  2 Dec 2026 01:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYXJgZCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACFE1F00897;
	Wed,  2 Dec 2026 01:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796173684;
	bh=+RJmWhDhsVp+dARFm2Li7RnXWeem0OafcN1suYSrX3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LYXJgZCdON9CtxDk97vV9JWOkScOA+s32j7o2hKG35s4uBCXQm8nPuvl6Q0TvClRl
	 XXrqAshvYaoTrvmASKELoI2YP45YoTNieSU8DoiSXQI04zCJfpF0JqQo8ZjiyaaHcO
	 HC7HYt2k3PLykHcnQ8MVrGsySWxUTnFaaNNsVrwEmlIpsaQBvb/1Df3BrUSF5uDJdN
	 oRudDGWRXgRyPgyexeFIn0GEOttfXXPy+Zt5Lld18f1dStYJYQ3K3flW2WY+8QbgZA
	 s5shYCrGf/pNkXp5qZl2KfsTN+w5McqSpqc6vr1UZL33CxdGXR9hP4jlNkDIrS4Ivg
	 +JvQcMoNkKbYQ==
Date: Tue, 1 Dec 2026 17:08:03 -0800
From: Oliver Upton <oupton@kernel.org>
To: Colton Lewis <coltonlewis@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	James Clark <james.clark@linaro.org>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mingwei Zhang <mizhang@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org, linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
Message-ID: <aw9vcwVL6DE1bGAV@kernel.org>
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-14-coltonlewis@google.com>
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
In-Reply-To: <20261119185215.632334-14-coltonlewis@google.com>

On Thu, Nov 19, 2026 at 06:51:55PM +0000, Colton Lewis wrote:
> Use try_cmpxchg_local() in __vcpu_rmw_sys_reg() so read-modify-write
> updates to vCPU system registers are atomic with respect to local
> interrupts and GICv3 pseudo-NMIs. This prevents lost updates when a PMU
> overflow handler (which may run as a pseudo-NMI that is not masked by
> local_irq_save()) updates PMOVSSET_EL0 concurrently with vCPU register
> accesses.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/include/asm/kvm_host.h | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 89683a690828e..103c25001c0d2 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -1313,12 +1313,14 @@ u64 kvm_vcpu_apply_reg_masks(const struct kvm_vcpu *, enum vcpu_sysreg, u64);
>  #define __vcpu_rmw_sys_reg(v, r, op, val)				\
>  	do {								\
>  		const struct kvm_cpu_context *ctxt = &(v)->arch.ctxt;	\
> -		u64 __v = ctxt_sys_reg(ctxt, (r));			\
> -		__v op (val);						\
> -		if (vcpu_has_nv((v)) && (r) >= __SANITISED_REG_START__)	\
> -			__v = kvm_vcpu_apply_reg_masks((v), (r), __v);	\
> -									\
> -		ctxt_sys_reg(ctxt, (r)) = __v;				\
> +		u64 __old = READ_ONCE(ctxt_sys_reg(ctxt, (r)));		\
> +		u64 __new;						\
> +		do {							\
> +			__new = __old;					\
> +			__new op (val);					\
> +			if (vcpu_has_nv((v)) && (r) >= __SANITISED_REG_START__)	\
> +				__new = kvm_vcpu_apply_reg_masks((v), (r), __new); \
> +		} while (!try_cmpxchg_local(__ctxt_sys_reg(ctxt, (r)), &__old, __new)); \

Urgh, my strong preference is that we avoid upgrading all RMW patterns
to atomics. I'm guessing you only need this for the overflow flags?

If that's the case then we should just special-case the handling of the
overflow flags, stuffing them in an atomic that can be drained from the
vCPU outside of an IRQ.

You'd need to make sure those flags are architectural before re-entering
the guest or vcpu_put().

Thanks,
Oliver
