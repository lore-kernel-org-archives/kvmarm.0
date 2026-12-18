Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622516;
	b=1He3QHmRA0DKt+g+1FgDY9IR4VNQQ3/X1jva8PV6ETV5d1awxnonn4+nRLpwfxFMHbi9
	 ctU58IRjNX9Gos/yUwNDWw2Vg4f8eREYW8W17gPz2o3E1JlrkphoDeTUjK757Sgstf8n6
	 wE+2zRKiVv/x8asUd3LIZxy8eo2vNM7PvnJuyJ/zTHnBGbr1C96vCPwHgbCCtIRrSEEzQ
	 MGjcZtEbfObRqpmhFQXavU5aSClsY49a1zJLVUCdn9h/vYtrxUJLfxU2CoiWA/LDknXq+
	 Yv4Z9GyawGC48ngBCsw5si1c7b8O5B8jBWrizayPy7hTzSU9kuw2WpH2KQZvG42HU0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622516;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xqG7Q4nvwo8fb+Hze+ZM808AUDNy4wcgWlt30oEIRC4=;
	b=Em2KbSwZVUvx204T8CNDfyqeIc3z1/Pl9IEXC9/nj/GUQrQMAHfXWHz1vF5+XqUxtOR7
	 rCcNEz0UplafOsJrxpcizRgjVoRambwtQTM/l0/DJCwNaeGzX4dWj5YW5r2UDwczLRdKf
	 AH/vhXYXZiDRs6RXQXw/Gv2KSqtGgXy8D8S12Z/0Vh6gd/DDAm0mVPvS6MPGbzDmK0xoV
	 YAlsWa7cYDOLI+FjV2e0Cf7ZQ+IuIxGGOktXBkbUdCWDE+PAp89YRJm9hgi7XBo3M9HzL
	 0b62tW4pkosgHDkezZbmmbScNyXsOf047X5QEcZ0zg2Tpbztkp7qysn2J5swLhDnrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3+HUSF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD12606A686;
	Fri, 18 Dec 2026 19:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3+HUSF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3F01F000DD;
	Fri, 18 Dec 2026 19:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622515;
	bh=xqG7Q4nvwo8fb+Hze+ZM808AUDNy4wcgWlt30oEIRC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f3+HUSF+lsc86tY+90qxrbPHHLJ67DvMlmh1iU/wY2tIipBz4tea+pPFx4lw0uK6i
	 gPvNLgjhgIoVWRm5vPVUypja1mYQJmW4L8OIJBXyQQFha49qy0uX7cO9nKQxGO52Lk
	 wQVqkfFUJpzFFMX7G5wOXV56jQvrpdgVnQg4YV9UuP6u7jxfcjRQJqm9XKH1jAwQAw
	 27onAzlT3Fk1TAy0G0kiFXPrfjbPyVJFUpMrfOdWovSJSHKV7qby00T/FqtpCb+0RL
	 p4dwgmxsMOOZzQc6jwob6JiC4UQCchcLtevkv4x/nRFzz567stXBdCRAvSGwLNT8ua
	 MuXirC1J8jNVw==
Date: Fri, 18 Dec 2026 11:35:14 -0800
From: Oliver Upton <oupton@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Kajetan Puchalski <kajetan.puchalski@arm.com>, kvmarm@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v2] KVM: arm64: nv: Sanitize CPTR_EL2
Message-ID: <ayWK8rUNdPBqKyCb@kernel.org>
References: <20261218161620.1059050-2-kajetan.puchalski@arm.com>
 <sashiko-outbox-278177@kernel.org>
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
In-Reply-To: <sashiko-outbox-278177@kernel.org>

On Fri, Dec 18, 2026 at 04:33:11PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] KVM: arm64: nv: undefined FEAT_SVE macro breaks config.c
>   compilation
> - [High] KVM: arm64: nv: handle_sve() forwards EC_SVE to vEL2 when SVE
>   is unexposed
> - [Low] KVM: arm64: nv: unconfirmed RESx status of CPTR_EL2 TFP/FPEN
>   without FP
> --
> 
> commit 9b19517cba02d7a6176a93d58fee4ed1f52b32f9
> Author: Kajetan Puchalski <kajetan.puchalski@arm.com>
> 
> KVM: arm64: nv: Sanitize CPTR_EL2
> 
> This commit moves CPTR_EL2 into the sanitised system register range,
> defines feature maps for its VHE and nVHE layouts, and applies the
> resulting RES0/RES1 masks in the vcpu_read_sys_reg() and
> vcpu_write_sys_reg() fast paths.
> 
> > diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
> > index adaf26ab93b85..f7a07119e481e 100644
> > --- a/arch/arm64/kvm/config.c
> > +++ b/arch/arm64/kvm/config.c
> > @@ -1295,6 +1295,33 @@ static const struct reg_bits_to_feat_map mdcr_el2_feat_map[] = {
> >  static const DECLARE_FEAT_MAP(mdcr_el2_desc, MDCR_EL2,
> >  			      mdcr_el2_feat_map, FEAT_AA64EL2);
> >  
> > +static const struct reg_bits_to_feat_map vhe_cptr_el2_feat_map[] = {
> > +	NEEDS_FEAT(CPTR_EL2_TCPAC | CPACR_EL1_FPEN, FEAT_AA64EL2),
> 
> [Severity: Low]
> This question rests on an architecture detail that could not be confirmed
> from the kernel source: when neither FEAT_FP nor FEAT_AdvSIMD is
> implemented on the system, are CPTR_EL2.FPEN (when E2H=1) and CPTR_EL2.TFP
> (when E2H=0) architecturally fixed as RES0/RES1 rather than writable?
> 
> If so, gating CPACR_EL1_FPEN here and CPTR_EL2_TFP in cptr_el2_feat_map[]
> only on FEAT_AA64EL2 lets an NV guest on a non-FP/AdvSIMD host write
> non-RESx values to them (and sanitising them to trap-enabled values would
> also require gating kvm_handle_fpasimd() on system_supports_fpsimd()).

Outside of fast model and QEMU incantations these implementations simply
do not exist. FEAT_FP + FEAT_AdvSIMD are mandatory for doing nested.
Next!

> > +	FORCE_RES0(CPTR_VHE_EL2_RES0),
> > +	FORCE_RES1(CPTR_VHE_EL2_RES1),
> > +};
> > +
> > +static const DECLARE_FEAT_MAP(vhe_cptr_el2_desc, CPTR_VHE_EL2,
> > +			      vhe_cptr_el2_feat_map, FEAT_AA64EL2);
> > +
> > +static const struct reg_bits_to_feat_map cptr_el2_feat_map[] = {
> > +	NEEDS_FEAT(CPTR_EL2_TCPAC | CPTR_EL2_TFP, FEAT_AA64EL2),
> > +	NEEDS_FEAT(CPTR_EL2_TAM, FEAT_AMUv1),
> > +	NEEDS_FEAT(CPTR_EL2_TTA, FEAT_TRC_SR),
> > +	NEEDS_FEAT_FLAG(CPTR_EL2_TSM, AS_RES1, FEAT_SME),
> > +	NEEDS_FEAT_FLAG(CPTR_EL2_TZ, AS_RES1, FEAT_SVE),
> 
> [Severity: High]
> Can forcing CPTR_EL2.TZ to RES1 here (and CPACR_EL1_ZEN to RES0 in
> vhe_cptr_el2_feat_map[]) cause handle_sve() to forward ESR_ELx_EC_SVE to
> vEL2 when SVE is not exposed to the guest?
> 
> Unlike CPTR_EL2.TAM, TZ=1 (which translate_cptr_el2_to_cpacr_el1() maps to
> ZEN=0b00) and ZEN=0b00 have trap-enabled polarity, so
> ____cptr_xen_trap_enabled() unconditionally returns true.
> 
> On an SVE-capable host running an NV guest without KVM_ARM_VCPU_SVE, an SVE
> instruction exits to handle_sve(), which calls
> guest_hyp_sve_traps_enabled() without checking vcpu_has_sve(vcpu).
> 
> handle_sve() then injects ESR_ELx_EC_SVE into vEL2 instead of UNDEF,
> regressing nVHE NV guests (where TZ previously reset to 0) and leaking host
> SVE presence.  Gating trap forwarding in handle_sve() or
> guest_hyp_sve_traps_enabled() on vcpu_has_sve(vcpu) should prevent this.

This is a pre-existing issue, which I've addressed below:

Thanks,
Oliver

From 009fb0b8cfe822750c7ac0949c5db4dc486f4952 Mon Sep 17 00:00:00 2001
From: Oliver Upton <oupton@kernel.org>
Date: Fri, 18 Dec 2026 11:05:13 -0800
Subject: [PATCH] KVM: arm64: nv: Only forward SVE traps when vCPU has SVE

Almost all SVE traps are handled early outside of nested, as
kvm_hyp_handle_sve() actually loads the guest context without taking a
full exit to the host. As such, handle_sve()'s main purpose is to UNDEF
guests that do not have SVE exposed.

Make the trap forwarding consistent and only forward SVE traps to the L1
if SVE was enabled for the VM.

Fixes: 399debfc9749 ("KVM: arm64: nv: Forward SVE traps to guest hypervisor")
Signed-off-by: Oliver Upton <oupton@kernel.org>
---
 arch/arm64/kvm/handle_exit.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
index 9931192735d4..5161a3ccd218 100644
--- a/arch/arm64/kvm/handle_exit.c
+++ b/arch/arm64/kvm/handle_exit.c
@@ -230,7 +230,7 @@ static int kvm_handle_unknown_ec(struct kvm_vcpu *vcpu)
  */
 static int handle_sve(struct kvm_vcpu *vcpu)
 {
-	if (guest_hyp_sve_traps_enabled(vcpu))
+	if (vcpu_has_sve(vcpu) && guest_hyp_sve_traps_enabled(vcpu))
 		return kvm_inject_nested_sync(vcpu, kvm_vcpu_get_esr(vcpu));
 
 	kvm_inject_undefined(vcpu);
-- 
2.47.3

