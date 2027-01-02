Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874761;
	b=kLiyYJTlJaELSbN7O8138fgvYdXk4AJTLKfs530OlIaKy1H6E43pblZzsiaECp+8fEpE
	 O72PyBo4QpG+M8ybs+kqBhIxP5+WQbkjTEC7Sy4VPnnYPS2gKChxz6VCdIbuzoKmL5MH9
	 i5SMYLOIeVYJ1LaElBDjKuhv/7rcMoNcbkuJTsGVLljUp5iM90i01ievv0voIlmOvDUnf
	 1bGQ0wFyu9ZOJXC0cxBM2W80/fTKsHxqdVoLf1ciboZS3qEW3jCoUO8VlZxIilT2al7x2
	 kmXnz6NdGTqdYvvISAMMzdRW7i7Suc3XUjfaJSQpVGeQLMKRZ+CMjI4ptQ6CLcvc7Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HaU40zNOXKxm1cxFt2EakRHfXnj3/4de7VLlg5FTtu4=;
	b=czpD1UQv6ETrCLYfExJ0QW8amZTUwC/PdWePDVMdZsl5ujGw1dXk9Ub32Z3+xjbryTB6
	 EcLzrmfMbaqeZAjW+5BTXrjEFwWqfdL62TCzEVuoumqWTF7bJSS911nvl7OvHCdHwjuti
	 FVtURhViKoaw/YtQGmSWfgoKOymxdh0pBjqzYDfNORUGw5kU//vRo1iGxpIeRk2gRjUPF
	 3Di/cOPRvXPsouKDTL5jHOcFxlayjZX/FUfLajl5qHX/JXQWjYbpjqDiv8whDK24kkmkQ
	 Gn56lKqscyZnJGxnsA2oKuGbkyJHhSjROeQ6cOH4fNWMEuS/qZIkZaQuoJnM162cLgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtqPKcRs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39885606A31F;
	Sat,  2 Jan 2027 07:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtqPKcRs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8252C1F000C4;
	Sat,  2 Jan 2027 07:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798874760;
	bh=HaU40zNOXKxm1cxFt2EakRHfXnj3/4de7VLlg5FTtu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtqPKcRsZhyA7kHKWYEEEExsLYve/kftwc8FQZ8mMd1M3HHCt+N61U73YNTCW06n5
	 bqbPrfrExD+bCNbVe4277zHO8JbEP9pKkRtVsuijsBPJZrIG1KtbbFxV/4RMyEFg62
	 MKFMikl7qfhtLDrj7ODLqng9+lUPM89wVZf1Dyl2Kj6j+eByLWGWWv/qKyc1ai58m7
	 OtVgDGK4W1DLmnEQ2IFggIBXLC4dN/rAP3db5i+6d7aP0HpmomUi9gk0HR0lqAvG44
	 e9eATv2ngteYQvus4gz/OaZQObqdQl/2WgzT5UTJICKyu2KM7xlmBKYSu5Z9U6GTgK
	 NXwAxB0la8Qpw==
Message-ID: <sashiko-outbox-295236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] KVM: arm64: pkvm: Let the host emulate the
 vtimer registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haseeb Ashraf" <haseebashraf091@gmail.com>, kvmarm@lists.linux.dev
Cc: kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20270102071158.347246-4-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
 <20270102071158.347246-4-haseebashraf091@gmail.com>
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
Date: Sat, 02 Jan 2027 07:26:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: pkvm: unconfirmed EL0 trap priority for HOST_HANDLED
  vtimer regs
--

commit 0b24fca80ab62d9b8611ab7dba5c00a2f25ecf1f
Author: Haseeb Ashraf <haseeb.ashraf@siemens.com>

KVM: arm64: pkvm: Let the host emulate the vtimer registers

This commit enables the AmpereOne AC04_CPU_14 timer workaround in
protected KVM mode, forwards trapped virtual timer register accesses from
protected guests to the host, and skips EL2 virtual timer flush/sync when
the erratum is active.

[ ... ]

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

[Severity: Low]
When CNTHCTL_EL2.EL1TVT is set and guest CNTKCTL_EL1.EL0VTEN is 0 (with
HCR_EL2.TGE clear), can an EL0 access to CNTV_TVAL_EL0, CNTV_CTL_EL0, or
CNTV_CVAL_EL0 trap to EL2 ahead of guest EL1?  This rests on an ARM64
architectural trap-priority detail that this review could not confirm.

If EL2 takes the trap first, enabling has_broken_timer_cval() in pKVM
causes __timer_enable_traps() to set CNTHCTL_EL1TVT for protected VMs, and
these HOST_HANDLED() entries forward the trap to the host without checking
guest EL0 privilege or CNTKCTL_EL1.EL0VTEN.

handle_pvm_exit_sys64() does not expose CNTKCTL_EL1 to the host, and
access_arch_timer() emulates the access unconditionally.  Unprivileged
guest EL0 code would then be able to read, reprogram, or disable the
protected guest kernel's virtual timer instead of trapping to guest EL1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102071158.3472=
46-1-haseebashraf091@gmail.com?part=3D3
