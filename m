Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438632;
	b=3xkuQa5lmHA/whjXC1t9OdfpKdm9UFb4ivBVNwRe9GqkI2JAX64VD6iQ8EdVXwZTUfvt
	 qnEOgjxXDXdCEM6jJDQFE6wEMXGpyaawOjEcYqGEPMuOBTRWRfqke1FnyYDV4mD/HRvpu
	 3BYMri2eVBdiAAYrXXETcoe74Ti3zdr3cc7ZXsMbR7q7x7TLu6hfMepTl3kAH0wTnTn0e
	 1jb6bUCuftuUzb9JmCEjGvYTbtUI9/ufFVkBJdpfYXPmA7u5XrW3NxuJJ7X2btKB/qxit
	 8vbtTV3OXcG0rtmk4UCO5kXiQRquEi+WBVgh9j2x4XmvIlHADTsqFHSpXatCADDxq2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F10kzd4231RZl5266GLwxMJNFAiLjf2N4fOND5tdQDE=;
	b=B3hDiXyGSFdBrQWvTI70DiooMrgtCKUzWfZYexb7gcZ8jwUaW1Sose1JT6bNFaZHLX+m
	 z3UgNcs0LHYGwRzcOFSEgWfbiEK3BnTPdZTOXpFb+Ar/z4ppajds05KwuclP4kHsJTrOi
	 RNwiw0LWiyhp4eX10tenM/VVMex0SKJKghR54XYwuk43AHCjbol9ge1iGXyWEvHgmlZw4
	 +xk6LFXGdBjg7SreV3BcN2eX/oGs+sJGZrxgueY3+JajN5R+1B6exYjDjR5mklgD7jvi0
	 USso+9MO7YQEAI84afZpK91MrXCDlObjUA2H604mTqRBLB+5dNawnXn4S5IxBiYXpLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTDOXU8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0969F606A31D;
	Wed, 16 Dec 2026 16:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTDOXU8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937081F00936;
	Wed, 16 Dec 2026 16:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438631;
	bh=F10kzd4231RZl5266GLwxMJNFAiLjf2N4fOND5tdQDE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TTDOXU8ywlqJ5PmDUb2ubE+P+L8p5Ug6Hi7GHSAUHC7ywwJs3nQ9pNoQK5nzEKiBK
	 NDloNPWDqP80ncdtX/ej8YNk+WxuHX2V5l/D415Sxk5mJaY8tWAY33aX3fxAPGBAfG
	 n876MYSPA4f3wi/IHlcaKOOt5EpJ4rMxMk/7JDis8CiUiAt8n7vlLdX/qS5aqHgAm7
	 QyxMX8BHd8p8N6vPkE61Nzc260r7lNqTL5aGZ64ywyCDAvcKvkZKH8B35U0Qa9Xb1g
	 Ahak6aG/NQMoaHtTjdMp6+lfQOXjMGOYAZXtLBvIAwj08djYwZh8dhOElXgJrQru4k
	 4YATjkrof0n2w==
Message-ID: <sashiko-outbox-273479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/12] KVM: arm64: CCA: Add basic infrastructure for
 creating a realm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261216161749.161009-6-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-6-steven.price@arm.com>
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
Date: Wed, 16 Dec 2026 16:30:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: CCA: kvm_rmm_ipa_limit() omits
  RMI_FEATURE_REGISTER_0_LPA2 check
--

commit 322fe6b1d9b3048e6843ae46490eff24494a8922
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Add basic infrastructure for creating a realm

This commit introduces skeleton functions for initializing and destroying a
Realm VM, selects ARM_RMM_RMI in KVM Kconfig, and bounds Realm IPA sizes
against both the KVM and RMM limits.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> new file mode 100644
> index 0000000000000..a75f4c2512c0c
> --- /dev/null
> +++ b/arch/arm64/kvm/rmi.c
> @@ -0,0 +1,56 @@
[ ... ]
> +u32 kvm_rmm_ipa_limit(void)
> +{
> +	return u64_get_bits(rmi_feat_reg(0), RMI_FEATURE_REGISTER_0_S2SZ);
> +}

[Severity: Low]
Can RMM report RMI_FEATURE_REGISTER_0_S2SZ above 48 while
RMI_FEATURE_REGISTER_0_LPA2 is clear?  This rests on an RMM specification
detail that could not be confirmed from the kernel source, since
arm64_init_rmi() reads RmiFeatureRegister0 before selecting the granule siz=
e.

If so, on a 4KB or 16KB host with CPU LPA2 support, get_kvm_ipa_limit() can
return up to 52 while kvm_rmm_ipa_limit() returns the uncapped S2SZ value.
Unlike kvm_set_ipa_limit(), it does not cap to 48 bits without LPA2, so
kvm_init_ipa_range() would accept an IPA size above 48 that RMM cannot back.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216161749.1610=
09-1-steven.price@arm.com?part=3D5
