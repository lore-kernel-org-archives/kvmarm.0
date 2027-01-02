Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874996;
	b=QN6GiYG7Ua43FWNA2CulrPwQhSRGgQGVvCXvV5Mmw3h5BeHp5g21bcpme3iCZNz1XBs2
	 0tlRKoJEIQ3gxJy+IVISU8kPwsADQDIs4WW4BqghlW23Uys6LOfWzIREvw5yTLDwPCw97
	 Xm0unyDQm5VdkWfDYTQXfkH9chfiW4GL7ubaXlyCg0IEhadM0XflngUDpAk4o24mpqRix
	 ErQk4cltL1l/ykcQ+grDReeiCMd7Vlpxd97TFB9wdtNVlaKQTiwjEbJ4gB9hPd6C24xkb
	 WCmGsOofOaAMBlmSZzSQS35E8Bzwnk7kQQl1PD6VfK7RlcomL5s+O5ZZ49qrzccd5lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B7Xbl3uHvf8ljC+KbfIU6e+LgW6QogvonDcT44OTDkg=;
	b=A4hZ2Zrz8PlQZTUsu+W4TbE+a+MMzY6OiRODqYv+pXqFwtydmWVE3R1ITKORwVo9lMP9
	 5Cb317POj1b3/CrAHbaRU7R3XDqSVn/uNeqDsAg80rFbR4uHv+NqQGFGjO7HWQXekB1/w
	 gn1dr021ZCn2SWhlzFtFhxozy4ykCWfJF+ZPJNUG9nIEAjaPtPLGiJWtHNeFV4hMTXXZm
	 OdqtnV/EJ9PgUw3APL99/+iole8LHCqFXT7eYgwqYc70p4VGWRQyHLauuE3WIDRV1+aIE
	 KdZ+ODB+m4mbWwzdbYFcVsYvBEk8s1Mn+pUzZwkjAELzAyjkJCH61W0T3szS9e9nxQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CyX9/u+R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C492606A684;
	Sat,  2 Jan 2027 07:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyX9/u+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF901F000C4;
	Sat,  2 Jan 2027 07:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798874995;
	bh=B7Xbl3uHvf8ljC+KbfIU6e+LgW6QogvonDcT44OTDkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CyX9/u+R68OiwT0sTT5OY7H6T97IAxob2LKXesiE61eheYm9WA6CTC46GA02g0PwW
	 xEi2Rgg4kJdwcLvuBP1X5XRc6/MiGly0PiTusqGdmdpQR12/nMpg0UtFOOxjizMWqJ
	 AQwOqFEtC0T1lQbYgaYx79XqQytzWflEHzomlVf/5rurDqwXV4xyz8yNGFCGWi65OI
	 SitE6JpSNPgGct5S7wrZmfhydDXOiIHkaxy3wwXrUzHuyDi/ypoXJYM/zfRjKTjMHw
	 ZAsxBJbDAfS2HGPh9+nRFk17X0vM0SsXYYZCuiEZZwYNWYfbAsxXv62oqI0EIiGJUO
	 K/g8V2K8aPnoA==
Message-ID: <sashiko-outbox-295239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] KVM: arm64: Work around AmpereOne timer erratum
 AC04_CPU_14
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20270102071158.347246-3-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
 <20270102071158.347246-3-haseebashraf091@gmail.com>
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
Date: Sat, 02 Jan 2027 07:29:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] KVM: arm64: AC04_CPU_14 sets CNTHCTL_EL1TVT/TVCT without E2H=3D1
  or ECV check
- [Low] KVM: arm64: Does CNTHCTL_EL1TVT trap EL0 vtimer access ahead of
  EL1?
- [Low] KVM: arm64: Does CNTHCTL_EL1TVT trap unhandled AArch32 CNTV_* on
  AC04?
--

commit 03bd5e1c3a1bde4865da0fea2841214397c47691
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14

This commit works around AmpereOne erratum AC04_CPU_14 by forcing KVM to
trap guest virtual and physical timer accesses and derive hardware
compare values within 2^63 counts of the counter in timer_apply_offset().

> diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
> index 942720e35b0bb..cff273f192dd2 100644
> --- a/arch/arm64/kvm/arch_timer.c
> +++ b/arch/arm64/kvm/arch_timer.c

[ ... ]

> @@ -838,16 +839,26 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, =
struct timer_map *map)

[ ... ]

>  	/*
>  	 * For the poor sods that could not correctly subtract one value
>  	 * from another, trap the full virtual timer and counter.
> +	 * AC04_CPU_14 traps the timer registers with any offset, and the
> +	 * counter with a non-zero one, as for a broken CNTVOFF_EL2.
>  	 */
> -	if (has_broken_cntvoff() && timer_get_offset(map->direct_vtimer))
> -		tvt =3D tvc =3D true;
> +	voff =3D timer_get_offset(map->direct_vtimer);
> +	if (vtimer_cval_translated(voff))
> +		tvt =3D true;
> +	if (has_broken_cntvoff() && voff)
> +		tvc =3D true;

[Severity: Low]
Can an EL0 access to CNTV_TVAL_EL0, CNTV_CTL_EL0, or CNTV_CVAL_EL0 trap
to EL2 under CNTHCTL_EL2.EL1TVT ahead of trapping to guest EL1 when
guest CNTKCTL_EL1.EL0VTEN is 0?  This rests on an ARM64 trap-priority
detail that the review could not confirm.

If so, this patch enables CNTHCTL_EL1TVT unconditionally for guests on
AmpereOne AC04 and AC04_1 r0p0 (here and in __timer_enable_traps()),
while access_arch_timer() emulates those accesses without checking
vcpu_mode_priv() or CNTKCTL_EL1.EL0VTEN.

Unprivileged guest EL0 userspace could then read or reprogram the guest
kernel virtual timer instead of taking an undefined instruction
exception at guest EL1.

[Severity: Low]
Does CNTHCTL_EL2.EL1TVT trap AArch32 CP15 accesses to CNTV_TVAL,
CNTV_CTL, and CNTV_CVAL, and does AmpereOne AC04 or AC04_1 r0p0
implement AArch32 at EL0 or EL1?  This rests on architecture and
hardware details that the review could not confirm.

If both are true, setting CNTHCTL_EL1TVT traps AArch32 virtual timer
accesses into cp15_regs[] and cp15_64_regs[], which omit AArch32
CNTV_TVAL, CNTV_CTL, and CNTV_CVAL, so unhandled_cp_access() injects an
undefined instruction exception into the guest.

[ ... ]

> @@ -1452,6 +1463,19 @@ static void kvm_timer_handle_errata(void)
>  		static_branch_enable(&broken_cntvoff_key);
>  		kvm_info("Broken CNTVOFF_EL2, trapping virtual timer\n");
>  	}
> +
> +	/*
> +	 * AC04_CPU_14 is mitigated with the same emulation, even though
> +	 * CNTVOFF_EL2 works on these CPUs. The capability only matches where L0
> +	 * has to mitigate it, so there is nothing else to check here.
> +	 */
> +	if (has_broken_timer_cval()) {
> +		static_branch_enable(&broken_cntvoff_key);
> +		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
> +	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
> +		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
> +		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected =
mode\n");
> +	}
>  }

[Severity: Low]
Are CNTHCTL_EL2.EL1TVT and CNTHCTL_EL2.EL1TVCT RES0 or inactive when
HCR_EL2.E2H is 0 or when ID_AA64MMFR0_EL1.ECV is 0 (and can a matching
environment lack FEAT_ECV)?  This rests on architecture and silicon
details that the review could not confirm.

Unlike the QCOM Oryon check above, has_ampere_ac04_cpu_14() reads raw
SYS_ID_AA64MMFR1_EL1 without checking ID_AA64MMFR0_EL1.ECV, and this
branch enables broken_cntvoff_key without checking has_vhe() ||
has_hvhe().

Booting an affected host with kvm_arm.mode=3Dnvhe runs EL2 with
HCR_EL2.E2H =3D=3D 0 while has_broken_timer_cval() stays true, so
__timer_enable_traps() still writes CNTHCTL_EL1TVT and CNTHCTL_EL1TVCT.

If hardware does not trap virtual timer and counter accesses there,
timer_restore_state() zeroes CNTVOFF_EL2 while timer_save_state() skips
reading SYS_CNTV_CVAL back, silently losing guest CNTV_CVAL_EL0 and
CNTV_TVAL_EL0 writes and exposing offset 0 on CNTVCT_EL0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102071158.3472=
46-1-haseebashraf091@gmail.com?part=3D2
