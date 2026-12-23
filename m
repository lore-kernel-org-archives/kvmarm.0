Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000660;
	b=vqLzlx6kCDHVtsB2BpbErYN2A7bxFlAOJowQwkUiopnLjEQQmf+0D/Gi44Q8WM2Z9HS8
	 ypaQVqRCbdTScyFf+S1GnL0BV607LwsfIiry6A8QCxrhgVC74f8O029DcMZVvci1VwflK
	 y5SDrvO4J0JuZvgGOdfydUCnsl5vqHWVXdfMDC4oWqtNAQMFb8F6iRCaaWycKl97GZxyC
	 +97Kd8zpRWMMdUIDubI1o0EOOGcGf5wUjKIpX50UGU246uyPCzdofWMqTv6XJK1K2lEpM
	 21QtkC5DoLE5kmRK3o6ZIN7YjRfDx10XvcKrlex/vOaK33R2zcnVfZtAVw3KNS5WbvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CmdVmImxy7IwScgKsDG8Y8nnDIb4P/zMN30O9xerYfU=;
	b=GsTd4dr3xtylkM2uBoZNifTkszUMfyA/3BORLuHs0FH1aNuUOEtKMYbL5Yqf4tIiRBpm
	 p2DdhMwexu3mxpEZrSQeRap4lSI3KwLFy/6hiE0IP0Uk27PFmhIbYteRf9zb8vH2i7eBO
	 a3wFrEpJVDS77jaa1xrghxfKI39oA6pgTB9dObgQQrAEuI39AQ+8fp/O/ujKje3BWltmg
	 pxENJEogLd53q1XMiVAQ1V1Isslkn030eFwOb8CEJwhMe8iLvOJALevg2O30qW4wP+52/
	 xlLw3kDGQO/4zxlOCoHuq+2ZBdNhneey/64phBBShXs7OOLvStQb/fUCLPDCcfWdiJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEwdqeDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537F2606A31A;
	Wed, 23 Dec 2026 04:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEwdqeDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B121F000D9;
	Wed, 23 Dec 2026 04:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000660;
	bh=CmdVmImxy7IwScgKsDG8Y8nnDIb4P/zMN30O9xerYfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dEwdqeDMXBsgE6oclQKc/KJX/7THdjNCnTOKCovvTnfX7Wl3/6+gGmeqNB0/fzdtt
	 K3hftkbnhRcYkkRXmIXGubI5l4EQlIreuj4asbA7gb3zvHGBS395WjLnQ9WPD19U0M
	 xNmfyxnufHJuIz+9J22fI0ekbL1ofZaIFZFVEMv51rOVXrqRHIUnZwxtVSQPcxZNu3
	 3l6f1VwKjDwDv4aM63BjCfGy2Cf3/w12IayleUHNE6n9NSSDTRAjMbAUsuTo8hdsmD
	 zJ0VDRTwdJulDVZShXRWtODV6/rbTWji+C2NNyd2JqLhy9M7gmvPVMBYryqsEUvEXw
	 DGDJCJG1K8Vgg==
Message-ID: <sashiko-outbox-285507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 58/86] KVM: arm64: pvm: Retry failed instruction
 fetches through guest memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-59-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-59-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:37:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: pvm: guest S1 fallback walk faults abort KVM_RUN
  with -EFAULT
--

commit 7ed9b919f622568c8ef6fd464eca432c5faaf6b3
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Retry failed instruction fetches through guest memory

This patch adds a fallback in kvm_handle_unknown() to walk the guest
stage-1 page tables under SRCU and read the faulting instruction from
guest memory when hyp could not capture the opcode.  It retries at the
same PC on -EAGAIN and returns -EFAULT for other failures.

> diff --git a/arch/arm64/kvm/handle_exit.c b/arch/arm64/kvm/handle_exit.c
> index 14088eacd68d8..5bbc61837b303 100644
> --- a/arch/arm64/kvm/handle_exit.c
> +++ b/arch/arm64/kvm/handle_exit.c

[ ... ]

> @@ -270,11 +271,16 @@ static int kvm_handle_unknown(struct kvm_vcpu *vcpu)
>  		return 1;
>  	}
> =20
> -	if (!vcpu->arch.trapped_insn_valid)
> -		return -EFAULT;
> -
> -	insn =3D vcpu->arch.trapped_insn;
> -	vcpu->arch.trapped_insn_valid =3D false;
> +	if (vcpu->arch.trapped_insn_valid) {
> +		insn =3D vcpu->arch.trapped_insn;
> +		vcpu->arch.trapped_insn_valid =3D false;
> +	} else {
> +		ret =3D kvm_pvm_read_guest_insn(vcpu, &insn);
> +		if (ret =3D=3D -EAGAIN)
> +			return 1;
> +		if (ret)
> +			return ret;
> +	}
> =20
>  	if (aarch64_insn_is_hvc(insn)) {
>  		vcpu->arch.fault.esr_el2 =3D ESR_ELx_IL |
> diff --git a/arch/arm64/kvm/pvm/exception.c b/arch/arm64/kvm/pvm/exceptio=
n.c
> index 7a5877e4eee40..384838be76b55 100644
> --- a/arch/arm64/kvm/pvm/exception.c
> +++ b/arch/arm64/kvm/pvm/exception.c

[ ... ]

> +int kvm_pvm_read_guest_insn(struct kvm_vcpu *vcpu, u32 *insn)
> +{
> +	struct kvm *kvm =3D vcpu->kvm;
> +	struct kvm_s1_trans trans =3D {};
> +	u64 pc =3D *vcpu_pc(vcpu);
> +	__le32 opcode;
> +	int idx, ret;
> +
> +	*insn =3D 0;
> +	if (!IS_ALIGNED(pc, sizeof(opcode)))
> +		return -EFAULT;
> +
> +	idx =3D srcu_read_lock(&kvm->srcu);
> +	if (kvm_pvm_vcpu_mmu_enabled(vcpu)) {
> +		ret =3D kvm_pvm_walk_shadow_s1(vcpu, pc, &trans);
> +		if (ret =3D=3D -EAGAIN)
> +			goto out;
> +		if (ret || !(trans.px || trans.ux)) {
> +			ret =3D -EFAULT;
> +			goto out;
> +		}
> +	} else {
> +		if (pc >=3D kvm_phys_size(&kvm->arch.mmu)) {
> +			ret =3D -EFAULT;
> +			goto out;
> +		}
> +		trans.output =3D pc;
> +	}
> +
> +	ret =3D kvm_pvm_read_guest_page(kvm, trans.output, &opcode, sizeof(opco=
de));
> +	if (!ret)
> +		*insn =3D le32_to_cpu(opcode);
> +out:
> +	srcu_read_unlock(&kvm->srcu, idx);
> +	return ret;
> +}

[Severity: Medium]
Can a concurrent guest page-table update or memslot removal abort KVM_RUN
with -EFAULT here?

kvm_pvm_walk_shadow_s1() walks guest stage-1 tables without excluding other
running vCPUs:

vCPU0                                  vCPU1 / host
UNKNOWN trap at pc
                                       kvm_pvm_unmap_all()
kvm_pvm_guest_insn_read() fails
handle_exit() -> kvm_handle_unknown()
  kvm_pvm_read_guest_insn()
                                       guest BBM clears S1 PTE at pc
    kvm_pvm_walk_shadow_s1() -> 1
  returns -EFAULT                      <-- aborts KVM_RUN

kvm_pvm_read_guest_insn() collapses guest stage-1 walk faults (ret =3D=3D 1=
),
non-executable mappings (!(trans.px || trans.ux)), and reads where a
memslot is no longer present into -EFAULT.  kvm_handle_unknown() only
retries on -EAGAIN and propagates -EFAULT straight out of handle_exit(),
killing the guest VM instead of keeping the fault contained.

Retrying at the unmodified pc (returning 1 from kvm_handle_unknown()) on
guest walk, permission, or absent-memslot failures would let the guest
re-enter and either recover once the update completes or take a normal
instruction abort through pvm_handle_guest_abort(), reserving -EFAULT for
genuine host copy_from_user() failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D58
