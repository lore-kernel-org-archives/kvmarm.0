Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694120;
	b=hD7qQRkmgYgRxzUyoQLnUo/4vdPe5ic2pdJprKFj8vW2qoMmrkdpZvMSBjI0p5mY3Yna
	 zeqQN6+hbYK7ND17NYqZHLzl/KVQILdLko7V5wafGQJiL3EHHBP/fLz+2oeJMhQpNMrp8
	 ZHlLEgM39rm4dwBPBkaDsRqMkcqbZuXYBqlSG1eOUWt20Yp0AKyexlQFlTzJikyCGax5s
	 vcJCsumAJv5q4qU1GOp8TIcVw1Y0ux/P2yn3kYtgk/k209DA3Oc9WBXX/fbbhzE6Ib5rz
	 XTqOfc6JLQaGj6e0yVKZ4edbxsdIDfisGGA7cZkuIBmp2DopYXnTeCEAbDE/GCX1JQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fl3xoeDzU8rzRayl1PsLA7+0xDt4CDDndVXdS5FCiqA=;
	b=JfHas3U8MjKkzdA4eCRXaiDVpVeSpKuyh0BiXJXOyx2RKFwAY6EzLYzT0WJbYK2m93nK
	 4gA9rpe6IiwY8tbE+b8IDVreJG2e6QOOMP7GEwqHWTEZXZgNVZTOPRpGkZ2HfxCmnXG5H
	 +ZLMPxAV3njNsahk9u1L+nvsDAtUPMdeFXtxdmFCGVJk4cFTUfbNDU6oj6vEpwnSsNcK5
	 XcoCL8f4RXR2Fbn3iXYjWkun5Iq48IcRjoHUQPIsaB8gk3HU6ocN/BfxPfhG+L6zxOMwg
	 wbqJPahwIp3NflR4bF+E+al9QTb2W+s03Y99UJWNBX6AwlTLRsEMoqop+u/WhyQKRmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr+cj57A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C121F606A32D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 01:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr+cj57A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA5B1F0092B;
	Tue,  8 Dec 2026 01:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694120;
	bh=Fl3xoeDzU8rzRayl1PsLA7+0xDt4CDDndVXdS5FCiqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cr+cj57AZfd9NoYW2//h3wAn9TZpKOB31xgovL9cg8vgjFITT2TXJN6HScJJUFZAq
	 5iteesFhxto8nnDK0xp3YaEIRzSa4xu6pCCK1BXUNKO2uW23wS8kZIO2AdNLotM/Jh
	 g/76ZOkwAYiDCUuay0vYaAI6IkelQc7fXA4a/ZQjgxQQ55oqOCtb1aqI8BjftraCLZ
	 lLQqPWbNmVLWw+dDT/zqFgvgdSVvqp8GKxdsvFdOvnbGWBf3GdGphi2vwcZGp1Qfar
	 WJD2TvW27tqQvCdABhDd5fl6caz9kro799yU7SEUFcaXjfhzNYCzqZpgsw9xg3kuBh
	 VBSf8MRKrc0eg==
Message-ID: <sashiko-outbox-255545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] KVM: arm64: Save/Restore guest DISR_EL1 whenever
 the host has RAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minhang Zhang" <sesame_h@qq.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <tencent_161611BC45B9F60D8EE931433F2011CF1C08@qq.com>
References: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
 <tencent_161611BC45B9F60D8EE931433F2011CF1C08@qq.com>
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
Date: Tue, 08 Dec 2026 01:41:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: kprobe hyp_panic() from read_sanitised_ftr_reg() in
  host_has_ras()
- [Medium] KVM: arm64: VHE world-switch bsearch() overhead in
  host_has_ras()
--

commit 14845a1edfb3a9825741a4684d435286acea1028
Author: Minhang Zhang <zhangminhang@kylinos.cn>

KVM: arm64: Save/Restore guest DISR_EL1 whenever the host has RAS

This commit replaces the ARM64_HAS_RAS_EXTN capability check in the
VDISR_EL2 save/restore paths with a new host_has_ras() helper that reads
the sanitised ID_AA64PFR0_EL1.RAS field, so guest DISR_EL1 is preserved
even when CONFIG_ARM64_RAS_EXTN is disabled.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/=
hyp/include/hyp/sysreg-sr.h
> index 4a008c8a696ba..e90040d4c53c9 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> @@ -117,11 +117,35 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_co=
ntext *ctxt)
>  	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
>  }
> =20
> +/*
> + * Whether the host implements RAS is a property of the hardware, not of
> + * CONFIG_ARM64_RAS_EXTN: ARM64_HAS_RAS_EXTN is only registered when that
> + * config is enabled, yet HCR_EL2.AMO is set unconditionally, so VDISR_E=
L2
> + * must be saved and restored whenever the host implements RAS.
> + *
> + * Read the sanitised ID_AA64PFR0_EL1.RAS field. VHE can reach the host's
> + * sanitised register table directly; nVHE cannot, so it uses the copy m=
ade
> + * at hyp init time. has_vhe() is a compile-time constant in hyp code, so
> + * each object only references the branch it can link against.
> + */
> +static inline bool host_has_ras(void)
> +{
> +	u64 pfr0;
> +
> +	if (has_vhe())
> +		pfr0 =3D read_sanitised_ftr_reg(SYS_ID_AA64PFR0_EL1);
> +	else
> +		pfr0 =3D kvm_nvhe_sym(id_aa64pfr0_el1_sys_val);
> +
> +	return SYS_FIELD_GET(ID_AA64PFR0_EL1, RAS, pfr0) !=3D
> +		ID_AA64PFR0_EL1_RAS_NI;
> +}

[Severity: High]
Can calling read_sanitised_ftr_reg() here trigger hyp_panic() when a kprobe
is placed on it?

On VHE, __kvm_vcpu_run_vhe() calls sysreg_restore_guest_state_vhe() and
sysreg_save_guest_state_vhe() while VBAR_EL2 points to kvm_hyp_vector.
Both are marked NOKPROBE_SYMBOL, whereas read_sanitised_ftr_reg() and its
cpufeature.c callees are neither NOKPROBE_SYMBOL nor notrace.

A kprobe BRK in read_sanitised_ftr_reg() while kvm_hyp_vector is active
routes through el2_sync -> kvm_unexpected_el2_exception() -> hyp_panic(),
crashing the host on the next VHE vCPU entry or exit.  Ftrace or BPF fentry
probes would also run with kvm_hyp_vector active and HCR_EL2.TGE cleared.

An always-registered CPU capability or a static key initialized once from
sanitised ID_AA64PFR0_EL1.RAS would avoid calling out into cpufeature.c
from the world-switch path.

>  static inline bool ctxt_has_ras(struct kvm_cpu_context *ctxt)
>  {
>  	struct kvm_vcpu *vcpu;
> =20
> -	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
> +	if (!host_has_ras())
>  		return false;
> =20
>  	vcpu =3D ctxt_to_vcpu(ctxt);
> @@ -208,7 +232,7 @@ static inline void __sysreg_save_el2_return_state(str=
uct kvm_cpu_context *ctxt)
>  	if (!has_vhe() && ctxt->__hyp_running_vcpu)
>  		ctxt->regs.pstate	=3D read_sysreg_el2(SYS_SPSR);
> =20
> -	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
> +	if (!host_has_ras())
>  		return;
> =20
>  	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))

[Severity: Medium]
Does calling read_sanitised_ftr_reg() in host_has_ras() introduce a
per-world-switch bsearch() regression on VHE?

Previously this was a boot-patched static branch via ARM64_HAS_RAS_EXTN.
Now every VHE VM entry and exit runs read_sanitised_ftr_reg() ->
get_arm64_ftr_reg() -> get_arm64_ftr_reg_nowarn() -> bsearch() over
arm64_ftr_regs[] with indirect calls to search_cmp_ftr_reg().

For nested vSError switches, both __sysreg_save_el2_return_state() and
__sysreg_restore_el2_return_state() also call ctxt_has_ras() right after
host_has_ras(), and the compiler cannot eliminate the second out-of-line
call, resulting in four bsearch() lookups per round-trip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_1EE9D143682=
071CF561664BC2FB95E0DFA08@qq.com?part=3D2
