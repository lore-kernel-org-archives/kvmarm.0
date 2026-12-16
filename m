Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426823;
	b=XlYNEQKx+1LyuD+SoS42FU4QYuUWy46nwQdkNW0EHHotj7MwoDlGAXX36mn9ZkP3ojN0
	 KZxYnqMj1RVk/l+JGXWwxWB+DzxslGCcXulvqkoUw15OZBspMf/pFwbzOQiyq5/AqjjZE
	 t0L+ioYM0DcEOQFqii3nOnlnjriHDLQHlYRb5bJxz41UlMDFnm+3mtV0XqcbTnMXIGOk0
	 IILih7HHF/qIqEU91Zjk0qxd24fJ1xAXfmm+Erm4kLCw18eIiuUA8iJ/gJ31oN+g2rIsq
	 PTKYWnwFLMpf9OdJwCFHUq7GDaAuIY7beHsnsJ3m+g6B93zWwvLL06sdlP9yphjij7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZNND4K2/7JIgZC6Fn78R4PumQn1a6RrZ/RKfbMO1GmA=;
	b=RRomhDMvAhW8qk6WnDz/QOApRnBYpZS3tyYI7q3WKGkTSGAJNFi4Wd6sH4HADZBYy6n5
	 0TVOiIamY1tGCkGdJEhNq3iletvFJ2BK/h+9uLbkfOtwj6HOQD5Qnts6duVHNNZzQ2URL
	 zcWdKXnOJNdftIQ/X66CfZFJ2A2fUK8hfIrANiOBaZKVnSvDsWODVyJQ1AgGQOZRzKH8n
	 0QEPP2np5h1ucn0l9nlDrMr3GvCQAKVFPmnvKWzXEF/ep5PoA+VHpf6D7PfWqkT5miLBR
	 AgWT4W+CLe7d7EvqFHsIzhEErGjyhxi3NG+SuEzvSHuDzDEhp2dVyyS0wB/cR4MoyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCNSIlIA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B50A606A33C;
	Wed, 16 Dec 2026 13:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCNSIlIA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2609A1F01568;
	Wed, 16 Dec 2026 13:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426823;
	bh=ZNND4K2/7JIgZC6Fn78R4PumQn1a6RrZ/RKfbMO1GmA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CCNSIlIA5dtWmaaxNDbFgreBMiOzxjYn8HXG1yNbS5fRYtKm5jrz4JPxdYsVRYheg
	 qy5JpbK6eZNh4JVNawWP4VLpHMXvfi871MVH9lgC21WCcBI+zfWMJKlQz5kKDtONPH
	 jk4WLP96NVmw9ZF+T6KGessQ8M4N97tIx6OcN74Za5CwkBfYVQxwoeGyrs++5b87K4
	 tHk49fIEmjp/uNY0nOfCxZdeODKpRmmpJ/Jz/DJEEGk0AzEXD+qZEVOmi/oNBYPFHm
	 FVKNY1SbncRsPsUfG8dMF+SQznSMoyRQt2ZDiBQFsy8KGWV6YW2FAIib1w6qohtNSw
	 bImn+H91dJQqA==
Date: Wed, 16 Dec 2026 13:13:34 +0000
From: Will Deacon <will@kernel.org>
To: Tomohiro Misono <misono.tomohiro@fujitsu.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: Re: [PATCH v4 2/5] arm64: tlb: Add tlbi workaround for
 FUJITSU-MONAKA Erratum E#030001
Message-ID: <ayKOftiBboFbiEgj@willie-the-truck>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-2-3395c415bbe4@fujitsu.com>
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
In-Reply-To: <20261127-monaka-fix-for-upstream-v4-2-3395c415bbe4@fujitsu.com>

On Fri, Nov 27, 2026 at 02:36:31PM +0900, Tomohiro Misono wrote:
> FUJITSU-MONAKA Erratum E#030001 affects FUJITSU-MONAKA CPU
> when using TLBI range operations.
> 
> On affected FUJITSU-MONAKA CPUs, range-based TLBI operations
> targeting a VA or IPA may fail to invalidate TLB entries when
> addr[34:29] == all 1 && addr[28:0] == 0 for 512MB mappings.
> The affected instructions are:
>   RVA[L]E{1,2,3}*, RVAA[L]E1*, and RIPAS2[L]E1*.
> 
> Work around the erratum by dropping TLB range capability from
> ID_AA64ISAR0_EL1 before detecting system capability. This means
> TLB range operations are disabled on both host and guest.
> 
> Signed-off-by: Tomohiro Misono <misono.tomohiro@fujitsu.com>
> 
> ---
> Changes in v4:
>  - rework patch to drop TLB range capability from ID_AA64ISAR0_EL1
>    before detecting system capability so that both KVM/pKVM sees
>    the sanitized reg value
> Changes in v3:
>  - disable TLB range operations on both host and guest
>  - use ERRATA_MIDR_ALL_VERSIONS macro
> ---
>  Documentation/arch/arm64/silicon-errata.rst |  2 ++
>  arch/arm64/Kconfig                          | 18 ++++++++++++++++++
>  arch/arm64/include/asm/cpucaps.h            |  2 ++
>  arch/arm64/kernel/cpu_errata.c              |  7 +++++++
>  arch/arm64/kernel/cpufeature.c              | 17 +++++++++++++++++
>  arch/arm64/tools/cpucaps                    |  1 +
>  6 files changed, 47 insertions(+)

[...]

> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
> index a8a1a73ba1b8..caeb72935f2c 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -3998,8 +3998,25 @@ void __init setup_boot_cpu_features(void)
>  	setup_boot_cpu_capabilities();
>  }
>  
> +static void __init apply_fujitsu_030001_workaround(void)
> +{
> +	struct arm64_ftr_reg *regp;
> +	u64 val;
> +
> +	if (!cpus_have_cap(ARM64_WORKAROUND_FUJITSU_030001))
> +		return;
> +
> +	regp = get_arm64_ftr_reg(SYS_ID_AA64ISAR0_EL1);
> +	/* disable TLBI range operation */
> +	val = regp->sys_val & ~ID_AA64ISAR0_EL1_TLB_MASK;
> +	val |= SYS_FIELD_PREP_ENUM(ID_AA64ISAR0_EL1, TLB, OS);
> +	update_cpu_ftr_reg(regp, val);
> +}

I think we should do this with an erratum entry that is checked when
probing for range invalidation support. See how has_useable_cnp() checks
for ARM64_WORKAROUND_DISABLE_CNP.

Will
