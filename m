Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999015;
	b=1wmx/vq6AsaLFFhecBr46BqMF1pBHSyF6L1b1rIZD3ejz7JDI5maXnZElNKsjwQUlqLT
	 1NoExT7Ca6g/uEvU+afyLUOTtCkKtlcqu+/NRfvTwLnN/SsAOiDEhbIOloBjiBqDnoT9u
	 fr3g/9d7LTcpuazr+rrnNaCd4R1ONmiCpPgQffYyi50wOqp/1eYIkgDoougK7MpmOk+kM
	 GIgT/J+bEikETCJoKry/0M0tH6GRCZHm9/B+VUXpyKQVSGH3Ayk7nb0mXBKEbQAa94mU3
	 82pSPfl6lvjqppWjTsYJWbyM0b0lTxBTHdlHlk2ZmlDIbLTHqlDpSrWvACGcQKRcetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HjuRVtMX198Cj34fWqxdjQtv60JFB1SVXPwPDXRud80=;
	b=BVw0A9XAhjg0bsoFp2n6/x4aH1aLQIcnhFHxYiWdAi1hsHMLFWok6uBVmhf2+fgorKPY
	 ZTeHbYNT+BgNImRuwdyBb0gMsGBdkSSXf3AtPxynbSLA9hbLFomXMjKJBiGDjsc2O5KGz
	 uvWMdX370XjTZCbp9ZZsH2wYCCPII4m/5jGid6y0uIdDyJjaTIoQ4e1n8aifLGak7QUw6
	 5dpt+H6HIczlAYMGloMH/AZMjO4F35rQbMcCpipPZNE4ePDMcZIk1pGbbJLrRKi7QbdGu
	 lqZw5+zHzJylnr+Z6jXx4gS5f4oZkWx8Yqg4Vwuf3o3r1ZtrHr/lSeYH6NYUkveXEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR3HDJDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62F1606A31A;
	Wed, 23 Dec 2026 04:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OR3HDJDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE931F000D9;
	Wed, 23 Dec 2026 04:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999015;
	bh=HjuRVtMX198Cj34fWqxdjQtv60JFB1SVXPwPDXRud80=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OR3HDJDj1jTl3jEFKtF1Y4WOwFX17Sdf6sBLx4TVVWoYjZ0jEym2T5fyryEcVYtHO
	 eEst0Euisr9D3mMC8UYgfz2KbQKZh1hcsuhEhsyLb/H/ARf8sKatAMZJ1fZZ96b+re
	 XuCvsRyvM7eKZ+6Zwe0sQK3jDb5zEkrQPpucdIVlOL0fPMtC12TrbZaSowFPeEGdDK
	 vR0bAfWAIey/08avd4PWTMnzCNZ58HBoyES8dFT5vDB136lxUhdLpLpZE2wT6ztT7a
	 hyPVgdCm0uwqBM+6O80s6ATjjMsUN23mRngW70y/PeyEVajkCGkRhvoqA5pTNa8AOa
	 8pt2Y/tjx1o8g==
Message-ID: <sashiko-outbox-285452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 31/86] KVM: arm64: pvm: Stub guest debug register
 accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-32-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-32-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:10:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: pvm: ONE_REG and reset state mismatch stubbed
  debug registers
- [Low] KVM: arm64: commit message omits four newly stubbed PVM debug
  registers
--

commit c50abad404eab77c0f3628faa5f1213afbe67c4c
Author: Xiaodong Xie <xiexiaodong16@huawei.com>

KVM: arm64: pvm: Stub guest debug register accesses

This commit adds PVM trap handlers for guest debug system registers in
arch/arm64/kvm/sys_regs.c, stubbing MDSCR_EL1, breakpoint/watchpoint
slot 0, and several OS lock/claim debug registers as RAZ/WI while
injecting UNDEF for slots 1..15.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 7d87f00f59fa7..6e20b9fbcfbc9 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

> @@ -966,6 +969,9 @@ static bool trap_oslsr_el1(struct kvm_vcpu *vcpu,
>  	if (p->is_write)
>  		return write_to_read_only(vcpu, p, r);
> =20
> +	if (is_pvm_mode())
> +		return read_zero(vcpu, p);
> +
>  	p->regval =3D __vcpu_sys_reg(vcpu, r->reg);
>  	return true;
>  }

[Severity: Medium]
Should the reset, visibility, and userspace accessors for these debug
registers also be updated for PVM so that KVM_GET_ONE_REG and
KVM_SET_ONE_REG match what the guest sees?

SYS_OSLSR_EL1 still resets to OSLSR_EL1_OSLM_IMPLEMENTED while
trap_oslsr_el1() returns 0 in PVM mode.  KVM_GET_ONE_REG thus reports OS
Lock as implemented, while set_oslsr_el1() rejects writing 0 with -EINVAL
and accepts OSLSR_EL1_OSLK even though PVM ignores OS Lock.

Similarly, SYS_MDSCR_EL1 and all 16 DBG_BCR_BVR_WCR_WVR_EL1 slots remain
exposed in KVM_GET_REG_LIST and accept arbitrary writes via
KVM_SET_ONE_REG, even though PVM never loads guest debug state, treats
MDSCR_EL1 and slot 0 as RAZ/WI, and injects UNDEF for slots 1..15.

[ ... ]

> @@ -3507,13 +3529,19 @@ static const struct sys_reg_desc sys_reg_descs[] =
=3D {
>  	DBG_BCR_BVR_WCR_WVR_EL1(15),
> =20
>  	{ SYS_DESC(SYS_MDRAR_EL1), trap_raz_wi },
> -	{ SYS_DESC(SYS_OSLAR_EL1), trap_oslar_el1 },
> +	{ SYS_DESC(SYS_OSLAR_EL1), trap_oslar_el1,
> +	  .pvm_access =3D trap_oslar_el1 },
>  	{ SYS_DESC(SYS_OSLSR_EL1), trap_oslsr_el1, reset_val, OSLSR_EL1,
> -		OSLSR_EL1_OSLM_IMPLEMENTED, .set_user =3D set_oslsr_el1, },
> -	{ SYS_DESC(SYS_OSDLR_EL1), trap_raz_wi },
> -	{ SYS_DESC(SYS_DBGPRCR_EL1), trap_raz_wi },
> -	{ SYS_DESC(SYS_DBGCLAIMSET_EL1), trap_raz_wi },
> -	{ SYS_DESC(SYS_DBGCLAIMCLR_EL1), trap_raz_wi },
> +		OSLSR_EL1_OSLM_IMPLEMENTED, .set_user =3D set_oslsr_el1,
> +	  .pvm_access =3D trap_oslsr_el1 },
> +	{ SYS_DESC(SYS_OSDLR_EL1), trap_raz_wi,
> +	  .pvm_access =3D trap_raz_wi },
> +	{ SYS_DESC(SYS_DBGPRCR_EL1), trap_raz_wi,
> +	  .pvm_access =3D trap_raz_wi },
> +	{ SYS_DESC(SYS_DBGCLAIMSET_EL1), trap_raz_wi,
> +	  .pvm_access =3D trap_raz_wi },
> +	{ SYS_DESC(SYS_DBGCLAIMCLR_EL1), trap_raz_wi,
> +	  .pvm_access =3D trap_raz_wi },
>  	{ SYS_DESC(SYS_DBGAUTHSTATUS_EL1), trap_dbgauthstatus_el1 },

[Severity: Low]
Should the commit message mention and justify stubbing SYS_OSDLR_EL1,
SYS_DBGPRCR_EL1, SYS_DBGCLAIMSET_EL1, and SYS_DBGCLAIMCLR_EL1?

Adding .pvm_access =3D trap_raz_wi changes their PVM guest behavior in
perform_access() from UNDEF to RAZ/WI without disclosure in the commit
message.  While Linux guests access OSDLR_EL1, the other three registers
have no guest accesses in arch/arm64/ or entries in pvm_sys_reg_descs[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D31
