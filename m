Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971562;
	b=Gq5klOrOp0zOhR8bssjZCZai3gNB75SOz13JENIZ24R3fLreKiKgPBxmu713aZUnPTsH
	 8+LHfZD2op1dJ1cMO7ipCdQH4nusBcldTyNm0SW3v6/N6loseX7enYgjsGEH9t2UYAI0k
	 IhQDEVDq1TsdDBSp5cihVX2oEm1QTO6jXsoaZuMgX/xHqyXr1EHSICBAY5+0DeBDduzE9
	 JV24zeBS4FMM1OjYMkUh9W5DnhjIePq3ZQTsvfvnVfg3OOoTvYkesTAKFEXhMjkXze5gh
	 zuJbsQipGDtpVYb3Dv150f/Hk3/Uzz6zp+pKHqMCXliTlRECK6PL8RnCassdwUhD3zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TPJvhmJZ+ynAQXKhC40+H/+JlRHKtpqDbTxD5hNF5Tc=;
	b=NsH/URvlqb4145tUVbmamzig+HUMP8jd27nOP/PkSbZn9zcCpSh5QjrbV7E4Xc9YCH8B
	 9wo55gPreWh3qlT+wEKzUOajZhB/ZMqyLhl4cQpRM6fn5UDFhOAhtEvW9Jt+JC5R20048
	 N4G+bt1etBIUv1xbkItB0Ae43629FrtmXRU03e2cAG/VjgSAnq9+xY8fTatqKyhhfJmn6
	 +Ao6iN3J+ZWR38CtLsSQxGF5hsZyKFbTyUMglmVIpIGCVjf79BqU8+X/tCuMiVsLwKsc4
	 zvTEhUIvtquCYIAybeIWWXmXcTpKacG1nZn66NU+zN45fDx5JDDGMNUd2kwHMVwo+eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijSpVxDh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34226606A31A
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 06:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijSpVxDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4ACA1F00A04;
	Fri, 11 Dec 2026 06:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971562;
	bh=TPJvhmJZ+ynAQXKhC40+H/+JlRHKtpqDbTxD5hNF5Tc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ijSpVxDhY1yw/v2J8Cv8UPhT5Xz2gC896JK9FbDeUbaABXNbrUkBpTgRksvno4e6R
	 augEi8WKdE76gnrAQ43LubgpPxh1oUUVJpsImcww5qallF6BiIzvJkw6SuXqMyHGgj
	 4FEClG+tGgRVKckqILmVJ0UGird4H9etI6U0lY9brZSdxgc3EIBfFgERx5jLlxxBDv
	 CNSY2c8SyrUrFSCOQFD/Vw7qVtIHnokHykIyeuj3kKl/owq4AfQxgU+KnpBZQvywUj
	 Rxx52hr4vrmobC3iC1JZQinYSX6Prpywzl8GW59uSAZnKhbHnzcRxE2H+GPvnd6ijV
	 Elf/iQQhalxDg==
Message-ID: <sashiko-outbox-262716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] KVM: arm64: Discard guest deferred errors when
 RAS is hidden
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minhang Zhang" <sesame_h@qq.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-2-a0e7d79a6ac0@qq.com>
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
 <20261211-kvmarm-resend-v2-20261208-v4-2-a0e7d79a6ac0@qq.com>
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
Date: Fri, 11 Dec 2026 06:46:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: dead branch and redundant ctxt_has_ras() in
  sysreg-sr.h
--

commit b5a7a54f1ee443bae4d695c7a0d784bb84f65255
Author: Minhang Zhang <zhangminhang@kylinos.cn>

KVM: arm64: Discard guest deferred errors when RAS is hidden

This commit skips saving VDISR_EL2 on guest exit and clears it on guest
entry when FEAT_RAS is hidden from the VM, while preserving the existing
behavior for nVHE host contexts.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/=
hyp/include/hyp/sysreg-sr.h
> index 4a008c8a696ba..6cf4c503bcad9 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> @@ -211,6 +211,10 @@ static inline void __sysreg_save_el2_return_state(st=
ruct kvm_cpu_context *ctxt)
>  	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
>  		return;
> =20
> +	/* Discard the guest's deferred error state if RAS is hidden. */
> +	if (ctxt_is_guest(ctxt) && !ctxt_has_ras(ctxt))
> +		return;
> +
>  	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
>  		ctxt_sys_reg(ctxt, DISR_EL1) =3D read_sysreg_s(SYS_VDISR_EL2);
>  	else if (ctxt_has_ras(ctxt))
> @@ -364,7 +368,9 @@ static inline void __sysreg_restore_el2_return_state(=
struct kvm_cpu_context *ctx
>  	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
>  		return;
> =20
> -	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
> +	if (ctxt_is_guest(ctxt) && !ctxt_has_ras(ctxt))
> +		vdisr =3D 0;
> +	else if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
>  		vdisr =3D ctxt_sys_reg(ctxt, DISR_EL1);
>  	else if (ctxt_has_ras(ctxt))
>  		vdisr =3D ctxt_sys_reg(ctxt, VDISR_EL2);

[Severity: Low]
Are the remaining else if (ctxt_has_ras(ctxt)) checks in
__sysreg_save_el2_return_state() and __sysreg_restore_el2_return_state()
redundant now?

vcpu_has_nv() is compile-time false under nVHE/pKVM, and VHE only calls
these helpers on guest contexts.  Any path reaching the nested branch
therefore already passed ctxt_is_guest(ctxt) && !ctxt_has_ras(ctxt) with
ctxt_has_ras(ctxt) true.

Because ctxt_is_guest(ctxt) is a runtime check, the compiler retains the
duplicate ctxt_has_ras() lookup on nested VHE world switches, and the
trailing else vdisr =3D 0 in __sysreg_restore_el2_return_state() is dead
code.

Checking !ctxt_is_guest(ctxt) first for the nVHE host path, then
!ctxt_has_ras(ctxt), and finally vserror_state_is_nested() avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-kvmarm-res=
end-v2-20261208-v4-0-a0e7d79a6ac0@qq.com?part=3D2
