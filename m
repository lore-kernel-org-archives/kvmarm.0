Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272761;
	b=jtzHkQbb4FFyv56V6ao9DIBan+srH7P+o+s7C5p0flMy2cUSjFA6YGQQ2hC1Io6etgki
	 SjPPGuRB831WcY1WQIwumlMnf2yjpCYH4cIgih1kt3Bda+b8FHYKmiBgWs3u/Y9jPu/e0
	 nTkJWX4emWlHtyUnutumxUaVdZpdvGAJlxJgPBzVgDG98dxVJCuc/gS4CcCaXRQqrFT6W
	 sICsTQ/1OR4/gCkIDmdjnrTT8gozoEhTu1HvB+mcaudJfZQYbZ4KH38PyAMfgB0TvU0zJ
	 wqO+h/805B3LxR2Rbm/qUPna3r6eeBnv6QSVoraLLjsnBVpl9R4N8WxVDNdQZ7RNtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KrHweVfvMtguLpeXsd8X9s6v3p3bgs/d+tmOjrfuLa4=;
	b=EpjeEV2ePShfmgMlj0kjI2T8VwWXFga4aQvOwRwVLAKH4V1LUC5lAGgYoFMoUxvMBJvf
	 Bi6SV4Zrw93Q9B3YXrQrV5jULjyl6PxDZBQSo/Ocj0a5r3EUhPWoGhZ+XBdmKmEhey556
	 OUUvAnUpKzVQMe8czwLOvS5O2LDghw7vHQkyxdSZSq/06vLPOwtCKwzi+1NqQs9IU2jLK
	 MdMuA2+EfWuObtFx8bQRBnSGYxbVg282fSTTU3QH6mT5y/vkLMT7Naibxr7VKysWrXeds
	 /t6IliDY5hSyVp8UqsQlMuKfUkCSDGm4I0WwyUXTVb9MvfYa1eEJcJ9RY82ic5L9oAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZY9ZWgOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D115D606A31A;
	Sat, 26 Dec 2026 08:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZY9ZWgOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640001F000D9;
	Sat, 26 Dec 2026 08:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798272761;
	bh=KrHweVfvMtguLpeXsd8X9s6v3p3bgs/d+tmOjrfuLa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZY9ZWgOe2dp3NC2qlhSKg7QB6C6/VF/p73Z28ppDFmHR1etQGQgJIBpdbQw6Rr2CO
	 Y9wf3UePK5vtfgK+sKsqVir228rFnIGgwNofzCzqErCkJ4gLAvqM5SxztGhEuDkqey
	 bAZnmL6q/bVPncGO6MFEMrbJ1aCx40I7DE0pL9UcRioPWHXDrKyU/Mq+nEMV7lMQeh
	 42/Bq8k0jyvytCNiUL1TsDd80BcyCPZKm1aBE+ZoSGuW2mPjM05Stwh8lHeK2z9iMG
	 uFjkvgsn+olzmwfNmTtn2KYMeS5pLF0xj3dnqtDTw/czYhuDTFNqaKUm0nWPgQXh82
	 6sWQeJTk9xWPw==
Message-ID: <sashiko-outbox-288720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/13] KVM: arm64: Add support for FEAT_HDBSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-6-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-6-zhengtian10@huawei.com>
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
Date: Sat, 26 Dec 2026 08:12:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: ARM64_HAS_HDBSS not gated on CONFIG_ARM64_HW_AFDBM
- [Low] arm64: confirm whether FEAT_HDBSS requires EL3 trap-disable bit
  in booting.rst
--

commit 67d997b8627ef5ba6942432b02ef2d3cd4b75056
Author: Tian Zheng <zhengtian10@huawei.com>

KVM: arm64: Add support for FEAT_HDBSS

This commit adds CPU capability detection for Armv9.5 FEAT_HDBSS on VHE
systems, along with a system_supports_hdbss() helper.

> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeatur=
e.c
> index 64c333fc1064a..c7acf76dc6c8c 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -2001,6 +2001,11 @@ static bool hvhe_possible(const struct arm64_cpu_c=
apabilities *entry,
>  	return arm64_test_sw_feature_override(ARM64_SW_FEATURE_OVERRIDE_HVHE);
>  }
> =20
> +static bool has_vhe_hdbss(const struct arm64_cpu_capabilities *entry, in=
t scope)
> +{
> +	return is_kernel_in_hyp_mode() && has_cpuid_feature(entry, scope);
> +}
> +
>  bool cpu_supports_bbml3(void)

[Severity: Low]
Does FEAT_HDBSS define an EL3 enable or trap-disable bit (for example in
SCR_EL3) that firmware must set before EL2 accesses HDBSSBR_EL2 and
HDBSSPROD_EL2?  This rests on an architecture detail that could not be
confirmed from the kernel source.

If such a bit exists, has_vhe_hdbss() enables ARM64_HAS_HDBSS from
is_kernel_in_hyp_mode() and ID_AA64MMFR1_EL1.HAFDBS alone.  EL2 accesses to
those registers in later patches would trap to EL3 if firmware leaves the
bit clear, and Documentation/arch/arm64/booting.rst would need to specify i=
t.

[ ... ]

> @@ -2694,6 +2699,13 @@ static const struct arm64_cpu_capabilities arm64_f=
eatures[] =3D {
>  		ARM64_CPUID_FIELDS(ID_AA64MMFR1_EL1, HAFDBS, HAFT)
>  	},
>  #endif
> +	{
> +		.desc =3D "Hardware dirty state tracking structure (HDBSS)",
> +		.type =3D ARM64_CPUCAP_SYSTEM_FEATURE,
> +		.capability =3D ARM64_HAS_HDBSS,
> +		.matches =3D has_vhe_hdbss,
> +		ARM64_CPUID_FIELDS(ID_AA64MMFR1_EL1, HAFDBS, HDBSS)
> +	},
>  	{
>  		.desc =3D "CRC32 instructions",
>  		.capability =3D ARM64_HAS_CRC32,

[Severity: Medium]
Should ARM64_HAS_HDBSS be gated on CONFIG_ARM64_HW_AFDBM, matching
ARM64_HW_DBM and ARM64_HAFT right above it?

With CONFIG_ARM64_HW_AFDBM=3Dn on an HDBSS-capable VHE host,
system_supports_hdbss() returns true while kvm_supports_hafdbs() is false
and VTCR_EL2_HA is never set.  KVM then advertises HDBSS and reserves dirty
ring space even though kvm_arch_update_hw_dirty_mode() never enables it.

Wrapping this entry in #ifdef CONFIG_ARM64_HW_AFDBM and adding a matching
case to cpucap_is_possible() in arch/arm64/include/asm/cpucaps.h would keep
system_supports_hdbss() consistent with HAFDBS support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D5
