Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913262;
	b=n4pzqoWmwVqI23FJX4GHXkTCshS1XbZFdhAZj238E2B1mxeWhifVz1aEvQHlfpDnKp1F
	 TgnMqXSBSFMRI4F19wmmzti85X9ufD0aViwuVY+1aYFNnJTDicaRBhJiC5fUmP351pBk1
	 oESoYypTnU69TbENazfhi9YujbsKb2bZ6gB8MisW85KKclwPmtC9F0R/P6CTbGMLmJx4Z
	 aSoRgreHSKIh/lsy+Ae8UDhXrlqPxhUqVqg7HCQejNJ6Rojx1tkWfXwye+TgJN8aTdtoe
	 H8WMqwzfvKa2HKY0O7B9uc1ttQsjJE6k3pcwCOOqaw/rn+PliEp+tSJfXbheBp5Wlvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CQ84Q/B3OmqlIGy4fZefvGCQCKSwvDF9VzrHFRJFRFU=;
	b=m8mmkE5b/ITlWDoVNollY9hHgcbAxzwYCifOh9WkT/eCHzK5bMr4cVfOGMJ5VkP9tKx0
	 nemp8K4YU0W9CSWmhiRa5XlBPxZMWPg9aNGDALthlJg0eSJri6sTDA/LSgcNjISVQ0IUF
	 9aK48TZ0BkXe7vyHp0TU1l6COosLEvmHceIqI6nYI1Fo8h8C0Gqdcts4ufJ6/m42PgHYQ
	 aWAs4DO+N4TB3rxSfn2DnJJBfCU5QZg2Lny1fM83B9cyI++B5W3+PqxpM5AKp9YAlZhwP
	 sV+VqDvpgo91mg829LcM8/H6yVSPuBAvDwW9pNXnkLfBh73cAmF9NT/majirQosEisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUBN8t0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B6F606A329
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 14:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUBN8t0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECCA01F00A11;
	Thu, 10 Dec 2026 14:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913262;
	bh=CQ84Q/B3OmqlIGy4fZefvGCQCKSwvDF9VzrHFRJFRFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XUBN8t0fV4ZsIXYKDhsVcrE0PwDWu8jv/bq0wbnLdbEFw9Kf3WqdBisJ3tWW9H/lo
	 vei/o3+MxoZjOVo1of/XhMPQur8jMAc3nG/VZcUqlw5RJiUCd1NuVBTFHLc1Pc6ICU
	 gzlMoyRM51Ef2nFDAdidWrkclXvtAOSwXc8MuqA0asxobDZ7Ky7rYPjy2kTD9WEwAV
	 0gesqh5bAQGltDwRd8SqWjs8quNyqvTA5eoFOZYpzSL+ztmhWduOgbbo/gTQ6g5n1t
	 fFPu+PXRhhkVm00bQC6yTpRbhluOZ23pVck/X9JnpCMC2g1pwh0HQaOP/CkPKPh9QG
	 +bddb9uhI2lng==
Message-ID: <sashiko-outbox-261303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] KVM: arm64: timer: Work around AmpereOne
 AC04_CPU_14
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <34da1cfaa87a26731de166c04156d98ddce66ca5.1796901286.git.haseeb.ashraf@siemens.com>
References: <cover.1796901286.git.haseeb.ashraf@siemens.com>
 <34da1cfaa87a26731de166c04156d98ddce66ca5.1796901286.git.haseeb.ashraf@siemens.com>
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
Date: Thu, 10 Dec 2026 14:34:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: pKVM vtimer broken by HOST_HANDLED CNTV traps on
  AC04_CPU_14
- [Medium] KVM: arm64: disabling has_cntpoff() for AC04_CPU_14 traps
  CNTPCT reads
--

commit 09e5cd2b9b9e908e9c1d946bb7d6650091303a6d
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: timer: Work around AmpereOne AC04_CPU_14

This commit adds a workaround for AmpereOne erratum AC04_CPU_14 on systems
with FEAT_ECV by trapping guest accesses to the timer registers, keeping the
guest's compare value in the vcpu, and programming a clamped compare value
into the hardware while disabling CNTPOFF_EL2.

> diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe=
/sys_regs.c
> index e5502d5651b05..40fbb511b158d 100644
> --- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
> +++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
> @@ -524,6 +524,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] =
=3D {
>  	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
>  	HOST_HANDLED(SYS_CNTP_CTL_EL0),
>  	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
> +	HOST_HANDLED(SYS_CNTV_TVAL_EL0),
> +	HOST_HANDLED(SYS_CNTV_CTL_EL0),
> +	HOST_HANDLED(SYS_CNTV_CVAL_EL0),
> =20
>  	/* Performance Monitoring Registers are restricted. */
>  };

[Severity: High]
Does forwarding SYS_CNTV_*_EL0 to the host via HOST_HANDLED break virtual
timers for protected VMs?

Unlike CNTP, which is software-emulated in the host under nVHE/pKVM, CNTV is
a direct hardware timer whose state for protected VMs is owned by EL2:

arch/arm64/kvm/hyp/nvhe/hyp-main.c:flush_hyp_timer_state() {
	...
	write_sysreg(0, cntvoff_el2);
	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
	isb();
	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
}

When a protected VM writes CNTV_CTL_EL0 or CNTV_CVAL_EL0, the host programs
the hardware in kvm_arm_timer_write_sysreg().  On re-entry,
flush_hyp_timer_state() overwrites both registers from hyp_vcpu->vcpu's sta=
le
copies without timer_hw_cval(), losing the write so the timer never fires.

Using HOST_HANDLED also crosses the pKVM trust boundary by exposing protect=
ed
guest timer writes to the untrusted host in handle_pvm_exit_sys64() and
allowing the host to spoof reads in handle_pvm_entry_sys64().

Handling protected VM CNTV traps in EL2 against hyp_vcpu->vcpu, applying
timer_hw_cval() in flush_hyp_timer_state(), and preserving the guest's CVAL
in sync_hyp_timer_state() would avoid both issues.

[ ... ]

> diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
> index 80f96ea59f1ae..c688781c6c58b 100644
> --- a/include/kvm/arm_arch_timer.h
> +++ b/include/kvm/arm_arch_timer.h
[ ... ]
> +/*
> + * Not with AC04_CPU_14: CNTPOFF_EL2 needs the HW CVAL to be the guest's=
, so
> + * the physical timer takes the path of HW that doesn't have it.
> + */
>  static inline bool has_cntpoff(void)
>  {
> -	return (has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF));
> +	return (has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF) &&
> +		!kvm_timer_cval_quirk());
> +}

[Severity: Medium]
Does disabling has_cntpoff() here unnecessarily trap physical counter reads?

With has_cntpoff() returning false, timer_set_traps() sets tpc =3D true for=
 any
VM with a non-zero physical counter offset (such as via
KVM_ARM_SET_COUNTER_OFFSET).  Every guest read of CNTPCT_EL0 or CNTPCTSS_EL0
then traps instead of running natively in hardware.

Since tpt is already forced on under kvm_timer_cval_quirk(), memory always
holds the guest's physical CVAL.  Could CNTPOFF_EL2 stay enabled by
translating the hardware CVAL in __activate_traps() and __deactivate_traps()
for non-zero offsets, just as CNTVOFF_EL2 is kept for the virtual timer?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796901286.gi=
t.haseeb.ashraf@siemens.com?part=3D2
