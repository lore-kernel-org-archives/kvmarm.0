Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273072;
	b=UvO8QC9AMiaeUenA23HuMf+vHGK2rLLYo59tjskW3zivLz7uRxV9riqnjC26w8BJowdd
	 uJY4VX3LRNUOu7Hx5nRvQVQmlamLA3bc6+NxD18BxQpowmZSaq/8jErcXcKVHlkGRfh1Y
	 vPuarKu7ODzVY5skH6w1FyjEjDboDLdkJZoJ1EVjt8pTxqNAvNgvJiu3Fy7uvNA8Xb72M
	 MpoxFnHsf8bomBtHkS+leicLoeK7QQQMtDVAtadg11vvOCCyU5iZUZ9YI/PD3wCh0NCmJ
	 /X9Zw1yQLh/U7pqWA67LLG2ddn0HXS3PpJHtZSGFXU0umdTAU1HVyo56F4GpFc63FVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0EBRFgKt6o+2FjlUY986pWmkU0C0/1yUpe9+uFee4Ng=;
	b=sO4xv6Wecg6tA+dxCKvfvzlVpA2S3UoO2EV2l9eQxDbWJlYdNCoW+VwRXREJdz3FF+DF
	 tqyROTgs7Gj+etYiU/EpTKJ2kzvV16t0fNB+Pm9++1IlZg/4P1NhGXMrKKz6aSS7+/bLT
	 1y4jUbPddajSIB7veoJohNJGqyv90tGyoAedlgfNG4h9N6I25KiMu+jfewgdtiP82g7LP
	 O+TlxnK5K/Bh89R7CxxrcC/6LuCGw5OF6dMIOJGfkFnNxz9Hsq00PIpgDpCuxse8LZHyV
	 Pajmxzc3SzOWVNPCHNBa00lM04CkE46AWjFVbkweW1rpKNSRSdqiCQP42ntkESQ87zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H38dGKX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77A3606A31A;
	Sat, 26 Dec 2026 08:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H38dGKX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526E01F000D9;
	Sat, 26 Dec 2026 08:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273071;
	bh=0EBRFgKt6o+2FjlUY986pWmkU0C0/1yUpe9+uFee4Ng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H38dGKX61Kh3OMZsQAwzluMfnupf0gw7nb1tkQAg5HnB3mjArIjSPDDDVsIA4yWwn
	 Na16u5BuMhun08zOzkshS7+/uMhnacGuJDcZaKSwZswSAhHEfe3zw/ik0gFX9LTCBF
	 TluC7JAGDrT0H28DLtGNZzQNI2Q5/8Y/CSkZyBNNRJVgeWghb7nZeLi/yYq3ycop0Y
	 ey6+FjpquXMAFeHduO0XedQ3rUBDxfwX10G20wzG223t4YqavNJ1uDK5yS9+PpvVVl
	 FQ9NZiFnwRfwL4vkWjTxtpUR9O8ilTf/vtMh4Zt9gUiq55+KplPekH90A8Wy9c9jW7
	 4XWtZNFnLkWiw==
Message-ID: <sashiko-outbox-288726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/13] KVM: arm64: pgtables: Select the write bit by
 FEAT_HAFDBS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-3-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-3-zhengtian10@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 08:17:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: arm64: kvm_supports_hafdbs() checks unconditional
  ARM64_HW_DBM cap
- [Low] KVM: arm64: data race mutating stage2_pte_bits[] in
  kvm_ptdump_build_levels()
- [Low] KVM: arm64: spurious blank DBM column in non-HAFDBS stage-2
  ptdump output
--

commit 7736e3a1d4a8bd8b1428fb05cf5d27ff15cc0d40
Author: Leonardo Bras <leo.bras@arm.com>

KVM: arm64: pgtables: Select the write bit by FEAT_HAFDBS

This commit switches the stage-2 write permission bit from S2AP[1] to DBM on
VHE hosts that support FEAT_HAFDBS, using S2AP[1] to track dirty state while
preserving the legacy S2AP[1] write encoding otherwise.

Link: https://lore.kernel.org/all/20260901171558.2674031-2-leo.bras@arm.com/
Link: https://lore.kernel.org/all/20260901171558.2674031-3-leo.bras@arm.com/

[ ... ]

> diff --git a/arch/arm64/include/asm/kvm_pgtable.h b/arch/arm64/include/as=
m/kvm_pgtable.h
> index 808cdec41d8a9..922086844166d 100644
> --- a/arch/arm64/include/asm/kvm_pgtable.h
> +++ b/arch/arm64/include/asm/kvm_pgtable.h
> @@ -101,12 +101,32 @@ typedef u64 kvm_pte_t;
> =20
>  #define KVM_PTE_LEAF_ATTR_HI_S2_XN	GENMASK(54, 53)
> =20
> +#define KVM_PTE_LEAF_ATTR_HI_S2_DBM	BIT(51)
> +
>  #define KVM_PTE_LEAF_ATTR_HI_S1_GP	BIT(50)
> =20
>  #define KVM_PTE_LEAF_ATTR_S2_PERMS	(KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R | \
>  					 KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W | \
> +					 KVM_PTE_LEAF_ATTR_HI_S2_DBM | \
>  					 KVM_PTE_LEAF_ATTR_HI_S2_XN)
> =20
> +static inline bool kvm_supports_hafdbs(void)
> +{
> +	/*
> +	 * VHE only, as the dirty-mode update and the HDBSS paths are
> +	 * implemented in host context, which is EL2 only on VHE.
> +	 */
> +	return cpucap_is_possible(ARM64_HW_DBM) && has_vhe() &&
> +		!cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC03_CPU_38) &&
> +		cpus_have_final_cap(ARM64_HW_DBM);
> +}
> +
> +static inline kvm_pte_t kvm_pgtable_stage2_write_attr(void)
> +{
> +	return kvm_supports_hafdbs() ? KVM_PTE_LEAF_ATTR_HI_S2_DBM :
> +	       KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
> +}

[Severity: High]
As reported by Oliver Upton on v5 [1], the write bit needs to depend on
whether the system actually supports FEAT_HAFDBS, so does
cpus_have_final_cap(ARM64_HW_DBM) check that?

In arch/arm64/kernel/cpufeature.c, ARM64_HW_DBM is a weak local feature who=
se
matches callback has_hw_dbm() unconditionally returns true whenever
CONFIG_ARM64_HW_AFDBM is enabled.  The CPUID check and broken-DBM errata
checks in cpu_has_broken_dbm() only run per-CPU inside cpu_enable_hw_dbm()
and never clear ARM64_HW_DBM from system_cpucaps.

As a result, kvm_supports_hafdbs() returns true on VHE hosts that lack
FEAT_HAFDBS DBM support or hit broken-DBM errata such as Cortex-A55 and
Cortex-A510.  kvm_pgtable_stage2_write_attr() then sets bit 51 (RES0 without
FEAT_HAFDBS) in writable stage-2 descriptors, dirty-logging read faults
needlessly dirty host folios, and ptdump mislabels stage-2 PTEs.

Detecting system-wide FEAT_HAFDBS DBM support would need a capability that
checks ID_AA64MMFR1_EL1.HAFDBS and excludes broken-DBM CPUs across all CPUs.

[ ... ]

> diff --git a/arch/arm64/kvm/ptdump.c b/arch/arm64/kvm/ptdump.c
> index 9f0aebacea5bb..2b95ee389de9c 100644
> --- a/arch/arm64/kvm/ptdump.c
> +++ b/arch/arm64/kvm/ptdump.c
> @@ -26,7 +26,7 @@ struct kvm_ptdump_guest_state {
>  	struct ptdump_pg_level	level[KVM_PGTABLE_MAX_LEVELS];
>  };
> =20
> -static const struct ptdump_prot_bits stage2_pte_bits[] =3D {
> +static struct ptdump_prot_bits stage2_pte_bits[] =3D {

[ ... ]

> @@ -40,11 +40,17 @@ static const struct ptdump_prot_bits stage2_pte_bits[=
] =3D {
>  		.clear	=3D " ",
>  	},
>  	{
> -		.mask	=3D KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
> -		.val	=3D KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
> +		.mask	=3D KVM_PTE_LEAF_ATTR_HI_S2_DBM,
> +		.val	=3D KVM_PTE_LEAF_ATTR_HI_S2_DBM,
>  		.set	=3D "W",
>  		.clear	=3D " ",
>  	},
> +	{
> +		.mask	=3D KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
> +		.val	=3D KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W,
> +		.set	=3D "D",
> +		.clear	=3D "C",
> +	},

[Severity: Low]
Will leaving this KVM_PTE_LEAF_ATTR_HI_S2_DBM entry in stage2_pte_bits[] wi=
th
.clear =3D " " emit an extra blank column on non-HAFDBS hosts?

dump_prot() in arch/arm64/mm/ptdump.c prints " %s" whenever bits->clear is
non-NULL, so every dumped stage-2 PTE line gets two extra spaces between the
R and W columns when !kvm_supports_hafdbs(), and level[i].mask also includes
the RES0 DBM bit.

[ ... ]

> @@ -99,8 +105,21 @@ static int kvm_ptdump_build_levels(struct ptdump_pg_l=
evel *level, u32 start_lvl)
>  		return -EINVAL;
> =20
>  	mask =3D 0;
> -	for (i =3D 0; i < ARRAY_SIZE(stage2_pte_bits); i++)
> +	for (i =3D 0; i < ARRAY_SIZE(stage2_pte_bits); i++) {
> +		/*
> +		 * Without FEAT_HAFDBS, S2AP[1] is the write permission,
> +		 * so relabel that entry.  The entry is found by mask
> +		 * rather than position, and the DBM entry needs no
> +		 * change, as the bit is RES0 and never set.
> +		 */
> +		if (!kvm_supports_hafdbs() &&
> +		    stage2_pte_bits[i].mask =3D=3D
> +		    KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W) {
> +			stage2_pte_bits[i].set =3D "W";
> +			stage2_pte_bits[i].clear =3D " ";
> +		}
>  		mask |=3D stage2_pte_bits[i].mask;
> +	}

[Severity: Low]
Is mutating the file-static stage2_pte_bits[] here a data race?

kvm_ptdump_parser_create() calls kvm_ptdump_build_levels() after releasing
kvm->mmu_lock, so on hosts where kvm_supports_hafdbs() is false, concurrent
opens of stage2_page_tables perform unlocked writes to stage2_pte_bits[]
while concurrent reads in dump_prot() read bits->set and bits->clear.

Keeping two static const struct ptdump_prot_bits tables (one with DBM and o=
ne
without) and selecting between them in kvm_ptdump_build_levels() would avoid
the data race, keep the tables in .rodata, and drop the unused DBM entry on
non-HAFDBS hosts.

[1] https://lore.kernel.org/r/arxW4PUY3qqRkogl@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D2
