Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003800;
	b=LC+JLafSdPBF5WsgJg358AnUtts86aFRZlA4OXUg2tNvh4cToYiUGyyFHwsA2KedyEDV
	 c9MwxLE16+3IANifRBbrxPM80PQ23lP/x8mQWvXf38eL5FiHJb7Pez2OD4rRBj/6NBtWn
	 4wQ/Q1RSP+IrHIgWNfMH5ZS3PsM8JuN0wisKS2r9oF6F3Ss/33+aDMk+v9pAEZTlShQLd
	 aOI3/d/MCqNEJd6uI01ppefButlzZD4+m31ATaunQ2yQO5l2CrOWXdrrabto+bM8v+c6x
	 nuk3DfnOzKjuuBUfIqpaELocT0lQ+fmEvifHddJMDg2uv3e/tp1USKelvBkv1i6iz1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wqq0zk3AeW6p9h6TkNSMEfCMCeFrmbh7U90HsA/YzCM=;
	b=T+Z0pQ+h3+fr5X66PYkvq1EnuqK2qgZOKs86MpZybJyV1uPxsJwExucRy8xE2llWyHvz
	 PV4y7s6e+MsPbF0515RohNUrNvH3FOGBgSSDrknqpot1jMzLxoVzTW3KS/0NUjKOpmodM
	 1vXBrhkX9Z7NlOgu6jxNNMLUfGK5ZvNdgppje/PnnxEsWuvH3OGcp/Gs5gRJ6VEo8yjfp
	 4pgiO8ak7gZg8DLqU/w+YvGc8n560mfwAGRqPbu+Jw5f9i/qjgzEojj8qeK4PsSxTnMtQ
	 wcaj3MKw6570xAGgsPxFfHJDjhpMVJPPi9Z5CX55biZsv9Ki/IiXdC53jdc0kgBoxxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsXftnsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC79606A31A;
	Fri, 11 Dec 2026 15:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsXftnsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFEA1F01562;
	Fri, 11 Dec 2026 15:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003799;
	bh=Wqq0zk3AeW6p9h6TkNSMEfCMCeFrmbh7U90HsA/YzCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hsXftnsH3xgVkgdapK+WAia8x7zzTfa5rWzoIsMrXr/soz+O6fA3p2DtnwrJGm1J1
	 cOSYuivy69UCoC6CLwiySdwHJjaaf4O1yeLcTyc28I2/0rWoOhb0mdGg9cOwJQ3nr5
	 knQ3nHgjeYW+r1Kgvd5RvJ+bHg6Y8CHrYqlVPpyCpbrumPD/aPVZK3kZqVipi3ZbSq
	 mh52jeRZ0gLMU697pSagOvE5aw1Bp85IWT84NF6AcOUysvovTQvw4wIbkb/sNw4sgk
	 6cOG8op4hzNM4+som51D6QUaXqDfWTTeD5BF8ugfywG/ZWi6A81KjG4ugqjF8VAIPg
	 FBF3Xyr5z+o+w==
Date: Fri, 11 Dec 2026 15:43:12 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Kajetan Puchalski <kajetan.puchalski@arm.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: nv: Return 1 for every stage-2 walk fault
 the guest causes
Message-ID: <axwaBnMxbjSTIo-7@gremlin>
References: <20261210144152.3588019-1-fuad.tabba@linux.dev>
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
In-Reply-To: <20261210144152.3588019-1-fuad.tabba@linux.dev>

On Thu, Dec 10, 2026 at 02:41:52PM +0000, Fuad Tabba wrote:
> KVM's walk of an L1 guest's stage-2 tables returns 1 for a fault. An
> invalid VTCR_EL2.SL0, an out of range T0SZ and a descriptor that KVM
> can't read return -EFAULT instead. For those, KVM never retires an
> AT S12E{0,1}{R,W}, so the guest executes it forever, and on an L2 abort
> KVM injects a fault into L1 and then returns -EFAULT from KVM_RUN. KVM
> also WARNs each time check_base_s2_limits() fails, and the T0SZ range
> check leaves the syndrome at 0, an Address size fault.
>
> Return 1 for all three and drop the WARN. Set a stage-2 level 0
> Translation fault for an invalid SL0 (AArch64_S2InvalidSL(),
> AArch64_S2InconsistentSL()) and for an out of range T0SZ, which KVM
> doesn't clamp (AArch64_S2TxSZFaults()). A failed descriptor read keeps
> its external abort syndrome, as a failed descriptor update does.
>
> Fixes: 61e30b9eef7ff ("KVM: arm64: nv: Implement nested Stage-2 page table walk logic")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

LGTM thanks!

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>
> Notes:
>     Lorenzo hit the WARN from an L1 guest and asked for its fix to be
>     sent ahead of the rest of the series [1]. I've squashed it with
>     the two patches that followed it, since all three fix the same
>     bug. The remaining fixes from that series will follow as their own
>     series.
>
>     Tested on QEMU: npVM and pVM boots. With kvm-arm.mode=nested,
>     AT S12E1R with an invalid VTCR_EL2.SL0 reports the fault in PAR_EL1,
>     and an L2 load through a stage-2 table that KVM can't read no longer
>     fails KVM_RUN.
>
>     Based on Linux 7.4-rc3 (aebb727447640).
>
>     [1] https://lore.kernel.org/all/axlmAlb8ILqZKDph@gremlin/
>
>  arch/arm64/kvm/nested.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
>
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 4d83281a7a28b..5c3c9e9d19c66 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -286,13 +286,10 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
>
>  	stride = wi->pgshift - 3;
>  	input_size = get_ia_size(wi);
> -	if (input_size > 48 || input_size < 25)
> -		return -EFAULT;
> -
> -	ret = check_base_s2_limits(vcpu, wi, level, input_size, stride);
> -	if (WARN_ON(ret)) {
> +	if (input_size > 48 || input_size < 25 ||
> +	    check_base_s2_limits(vcpu, wi, level, input_size, stride)) {
>  		out->esr = compute_fsc(0, ESR_ELx_FSC_FAULT);
> -		return ret;
> +		return 1;
>  	}
>
>  	base_lower_bound = 3 + input_size - ((3 - level) * stride +
> @@ -318,7 +315,7 @@ static int walk_nested_s2_pgd(struct kvm_vcpu *vcpu, phys_addr_t ipa,
>  		ret = read_guest_s2_desc(vcpu, paddr, &desc, wi);
>  		if (ret < 0) {
>  			out->esr = ESR_ELx_FSC_SEA_TTW(level);
> -			return ret;
> +			return 1;
>  		}
>
>  		new_desc = desc;
>
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
> --
> 2.47.3
>

--
Cheers, Lorenzo
