Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059020;
	b=LkJQXX+B34WehGphSNrcV64D6cC64RN2Uzc8syhvR16LNu/UeqpLXyVMD7VvXqfbQoYu
	 mwRffEw8SyfWduTbwlTr8X3sqDeOcq9R5qIutfGOUJlfEU8NVxM2jlYXxQj8wsV/4pT/h
	 9TDnVT1F78ZZOCzZVdjBV+/GEa1B0vHV4NftHRMrtJ5Z+JT4lBO4LlUwvNh1ZRLQCX3ad
	 I6ss7JrT7iTe5dRqHislyvLAOrgkPieLL/UjllultMvfMh7QpMWMsvI1N7tK34ak8Aodz
	 Rr1PoOzFzQD7jYOT2183BnR0lfuceahvOeqw4l5Juw6DMo9UjJWEOFdpmEZe5oD2tiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yZIrmj9QmzcqFkeKuFRcLIMeXI+vFUwj51/O+WRx20w=;
	b=2MtYHMCFV4Dc9cPMjtS9ubrOmnPM3rSY7IyINPvs73/PNvyZ/C+GxEMZCJQ/fegxfcLQ
	 x1KEqi8nwsxw0lTVg3b+JgEwI9U7oA9Oje9K4hcqR9O1txAbQ3G8AoHIOm0bTafk2l283
	 2dqiOPEDBC/f1knO0PLnlpuwZfM7WhCdE0K6JDgiV0r9oEc/vQDE/CNXh/toFdjYZw04a
	 aejN/p+Gdl356H3jWngjZvNLKqdyYQJuMSLN5KP2DfICOyRNTavvZOG/T8Gblnc29N6BC
	 GDhuSSwTCm4zTEPVu5la4p8StRIUmf+0fRQa53QFGNODU0YEUanrGeUAOSqyzWc/8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/9GQm2b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D910606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 17:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/9GQm2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B457A1F00923;
	Mon, 30 Nov 2026 17:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059019;
	bh=yZIrmj9QmzcqFkeKuFRcLIMeXI+vFUwj51/O+WRx20w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W/9GQm2bASXqt8SvrzPUAO3fJOvxoHYtkI0FKluU/wf3gZCIrXHF/VDXCbzF4DH7N
	 oeDj0pHk9Q8ImBErHEJYNQFZ9p8FsszGaoxd9X2oBr9PVrm4r3uGje1y/PkM0SYcKk
	 bswPNe66avdFU4aG7TDCnoeUo/isEtutOIZrivMfOexJyOFsCiA3nQql7/Cpjm4dqH
	 vYm0Wga7JfE5VnhMeqOx8lgPMziVxJ7MaMGQFEYZ5bcOt0AbHfqTP2jXIQ60PNi7wg
	 OrWP3lMwk7MW0vSZgeoUjjWNn7KzcklYN+Z8wVm6x6YTE1ypSCftES6SBRJi62/Of8
	 1Vf78gK5RjkOg==
Message-ID: <sashiko-outbox-241680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22 10/16] KVM: arm64: Allow GCS to be enabled for
 guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mark Brown" <broonie@kernel.org>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-10-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
 <20261130-arm64-gcs-v22-10-80454edf47ea@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:16:59 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: mismatched GCSPR_EL2 gating in
  __sysreg_save_vel2_state()
--

commit f6054f7b916e4b0fccaad0bac682292e2674014d
Author: Mark Brown <broonie@kernel.org>

KVM: arm64: Allow GCS to be enabled for guests

This commit exposes ID_AA64PFR1_EL1.GCS to guests, including nested
virtualization guests, and registers its dependency on FEAT_S1PIE.

> diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
> index 6f668148ccc11..4e9c4cbba9af2 100644
> --- a/arch/arm64/kvm/config.c
> +++ b/arch/arm64/kvm/config.c
> @@ -330,6 +330,12 @@ static bool feat_s1poe(struct kvm *kvm)
>  		kvm_has_feat(kvm, FEAT_HPDS));
>  }
> =20
> +static bool feat_gcs(struct kvm *kvm)
> +{
> +	return (kvm_has_feat(kvm, FEAT_GCS) &&
> +		kvm_has_feat(kvm, FEAT_S1PIE));
> +}

[Severity: High]
Can a userspace VMM leak another guest VM's physical SYS_GCSPR_EL1 value in=
to
vcpu->arch.ctxt.sys_regs[GCSPR_EL2] before ID register dependencies are
finalized on first KVM_RUN?

feat_gcs() is only enforced by kvm_idregs_enforce_dependencies() during
kvm_vm_finalize_sys_regs() on the first KVM_RUN, while ctxt_has_gcs() checks
only ID_AA64PFR1_EL1.GCS.  In arch/arm64/kvm/hyp/vhe/sysreg-sr.c, the
save and restore paths for GCSPR_EL2 use different conditions:

arch/arm64/kvm/hyp/vhe/sysreg-sr.c:__sysreg_save_vel2_state() {
	...
	if (ctxt_has_gcs(&vcpu->arch.ctxt))
		__vcpu_assign_sys_reg(vcpu, GCSPR_EL2, read_sysreg_el1(SYS_GCSPR));
}

arch/arm64/kvm/hyp/vhe/sysreg-sr.c:__sysreg_restore_vel2_state() {
	...
	if (ctxt_has_tcrx(&vcpu->arch.ctxt)) {
		write_sysreg_el1(__vcpu_sys_reg(vcpu, TCR2_EL2), SYS_TCR2);

		if (ctxt_has_s1pie(&vcpu->arch.ctxt)) {
			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIR_EL2), SYS_PIR);
			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIRE0_EL2), SYS_PIRE0);

			if (ctxt_has_gcs(&vcpu->arch.ctxt))
				write_sysreg_el1(__vcpu_sys_reg(vcpu, GCSPR_EL2), SYS_GCSPR);
		}
}

If userspace initializes a vCPU with KVM_ARM_VCPU_HAS_EL2, clears
ID_AA64MMFR3_EL1.S1PIE or ID_AA64MMFR3_EL1.TCRX via KVM_SET_ONE_REG while
leaving ID_AA64PFR1_EL1.GCS enabled, and calls KVM_SET_VCPU_EVENTS before
KVM_RUN, vcpu_load() skips writing SYS_GCSPR in __sysreg_restore_vel2_state=
()
and leaves the previous guest's value in the hardware register.  The paired
vcpu_put() then executes __sysreg_save_vel2_state(), which saves that stale
hardware SYS_GCSPR value into GCSPR_EL2 where userspace can read it via
KVM_GET_ONE_REG.

Should __sysreg_save_vel2_state() also gate saving GCSPR_EL2 on
ctxt_has_tcrx() and ctxt_has_s1pie() (or kvm_has_gcs() check kvm_has_s1pie(=
))
to match __sysreg_restore_vel2_state()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-arm64-gcs-=
v22-0-80454edf47ea@kernel.org?part=3D10
