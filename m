Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796779334;
	b=C5i0dKW3KUYM9ZiVfyqP0Uv8JhCRzoVcizXwjaP+9i/hZQd1uEfYAKMiL6Sr2bIeE5GG
	 CR78zoziHtiaMuH6l5+oGYOUsg2kApXkN7pE3SprlTeh3sBDeiUPJ7QwUJdI8zVW2OfYD
	 4KePdY0TMnLnzw4y8lRmmIeAIB+NDIpr9RL0nJPKsXY4wbnZtZhfG5YSxydtgbTteO4D4
	 8Fc6vnEUwbY6PRzwJCsH/oAmqh7CwiOybKut1ud3mcd44AIuyHUgDkQ0Scks1T5RdSkro
	 yDAB9nQZzxM/NgQjGNmLbvK4iW4bNCHnvoA4/SodkQTW8jk927kXZNk1aq4+EYxEIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796779334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W9Jfl7Rk2sNkDSnMc0XYJiBKOYDjNKaa7oeJawTKo/Y=;
	b=dZ2E3W2xw5DZBVhDK7Vr3p2bqow4MzzUgRaCYxm6aAuzVEecc1+iADVl+Bjq8S83p2dQ
	 3Qsz8XCRZTN0zArPoU6QsS+cMam9JTCmFhxsr7yOWu4Sm71jwL66/mqN1yZNcb71rB9qk
	 Jh/a+PjyNQIF9/b5wzi0wDiTVAEPTZK+wjFyfRAos1SATxDToGic45HgR5KV19WXovIjH
	 qrWxy9NTYsReBuhIc0wW8A5lLIzu5o95BBNWwuqCEjtXXosCEAsr9xPnRNgiDcZGE1iKN
	 cFDMR23TZgPP2w54tLdITNr2A1JuikkwfIC2MVuAKXRqWfW5yOMuAj1279c8lq5dyVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQpspu5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AF7606A31D
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 01:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQpspu5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 492341F0092B;
	Wed,  9 Dec 2026 01:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796779333;
	bh=W9Jfl7Rk2sNkDSnMc0XYJiBKOYDjNKaa7oeJawTKo/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VQpspu5gxPVdjMvn3Pm2SVf+Y0PNQ9QP7vFFOpOjYSkksAsA1/X+W/1Vj0PwWnoYl
	 sr4y77dZd/VInJq1Ge8jlbX/HRaUhZqetcMLQRxheQ8mvs3t6UebM86w3Hl6VeOItK
	 svQ9Rfp92Q5gZNqBsIzvUqdfZtm/a2yav2zg5uBZygkuegU+GpM46j0fti0jhkQyaL
	 MPQ5qxKCEcT26WUgS2y+os4CbRrJfX1z9JRpu4Rx+49L0aVrUrMgEkJXWtOrpeRDmQ
	 5bD0tmxiD4h+y1oYNofLXqGzZhqXr72YoEaJYoFCIpaGYq5FhwHBlg2p9GIu7RNTH3
	 sC6CMMFT8P6gQ==
Message-ID: <sashiko-outbox-257793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v2 2/3] KVM: arm64: Save/Restore guest DISR_EL1
 whenever the host has RAS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minhang Zhang" <sesame_h@qq.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261209-kvmarm-resend-v2-20261208-v2-2-d5668bd97691@qq.com>
References: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
 <20261209-kvmarm-resend-v2-20261208-v2-2-d5668bd97691@qq.com>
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
Date: Wed, 09 Dec 2026 01:22:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: kprobe hyp_panic() from read_sanitised_ftr_reg() in
  host_has_ras()
- [Medium] KVM: arm64: VHE world-switch bsearch() overhead in
  host_has_ras()
--

commit b017335318b4660abf8db2db4e4a059d5dfed76a
Author: Minhang Zhang <zhangminhang@kylinos.cn>

KVM: arm64: Save/Restore guest DISR_EL1 whenever the host has RAS

This commit replaces ARM64_HAS_RAS_EXTN checks in VDISR_EL2 save/restore
and ctxt_has_ras() with a new host_has_ras() helper that reads the
sanitised ID_AA64PFR0_EL1.RAS field so guest DISR_EL1 is preserved even
when CONFIG_ARM64_RAS_EXTN is disabled.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/=
hyp/include/hyp/sysreg-sr.h
> index 4a008c8a696ba..e90040d4c53c9 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> @@ -117,11 +117,35 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_co=
ntext *ctxt)

[ ... ]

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
Can calling read_sanitised_ftr_reg() from host_has_ras() trigger a
hyp_panic() under VHE when probed?

__kvm_vcpu_run_vhe() runs sysreg_restore_guest_state_vhe() and
sysreg_save_guest_state_vhe() (both marked NOKPROBE_SYMBOL) while
VBAR_EL2 points to kvm_hyp_vector.  read_sanitised_ftr_reg() and its
callees in arch/arm64/kernel/cpufeature.c (get_arm64_ftr_reg(),
get_arm64_ftr_reg_nowarn(), search_cmp_ftr_reg()) are not marked
NOKPROBE_SYMBOL or notrace.

Attaching a kprobe to read_sanitised_ftr_reg() causes a BRK at EL2 under
kvm_hyp_vector, which enters el2_sync -> kvm_unexpected_el2_exception()
and calls hyp_panic(), crashing the host.  Caching RAS presence at init
in a static key or an unconditional CPU capability would avoid calling
out of hyp code here.

>  static inline bool ctxt_has_ras(struct kvm_cpu_context *ctxt)
>  {
>  	struct kvm_vcpu *vcpu;
> =20
> -	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
> +	if (!host_has_ras())
>  		return false;

[ ... ]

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
Does replacing cpus_have_final_cap(ARM64_HAS_RAS_EXTN) with
host_has_ras() add an out-of-line bsearch() to every VHE VM entry and
exit?

Previously this check compiled to a single boot-patched instruction.
Under VHE, host_has_ras() now calls read_sanitised_ftr_reg() ->
get_arm64_ftr_reg() -> get_arm64_ftr_reg_nowarn() -> bsearch() over
arm64_ftr_regs[] with indirect calls to search_cmp_ftr_reg() on every
world switch.

In addition, both __sysreg_save_el2_return_state() and
__sysreg_restore_el2_return_state() call host_has_ras() again via
ctxt_has_ras() on the nested vSError path, which the compiler cannot
deduplicate across the external call.  Using a static key or an
unconditional CPU capability would preserve the single-instruction fast
path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-kvmarm-res=
end-v2-20261208-v2-0-d5668bd97691@qq.com?part=3D2
