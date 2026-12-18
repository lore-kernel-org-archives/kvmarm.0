Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606335;
	b=L/jcvKldj3FgAZBQvk5psg6ynf9fivTwXpRjJQCnj9BH6XC0fFtB0TbwFxmWHrmJ169A
	 0p0EKOkqrltmMQOgkBHH6vst3AjE6lhUUPaBtPTnTF20Xwdx7/d1e8mwrls1lMPIlx2nq
	 I3NUodZtZAiLPpBaE2sU1fedd79nWekOqwp1vlKX2kqNSXPnNheUXjrZz06hzzlwclutA
	 Oo+amHzaq20LSt6+ha/qWb86OWRRKp64oQk5n/sHC/qMLVLXwKstJeFiGkeythPEN5kFx
	 ZhHi1ccHXQw1OEQf3pkV4TqOtJPnCG7NvTI8O0wDROmYI7mLVr7Fz2Wqj6UfQU7Gbew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9aSgI6EAnKLX0TKvHdeE2xSQZjxXFAIpnG3uTLCreWw=;
	b=qNgTUX4aC6BpspsthIawtLE+vEhKxLg/2KoGCUXeqtMP7CWWQKFXTQcrOcmG7ygsujY9
	 LIWTYIzJCy8LzHm7rVBpjkweRiezc8zxOcCh5uXoHg0ZJ2C3iaWWTPlGGRAorKWDLhVYa
	 lg5gP+uLb1SaQkFfS5Q4QH3qN+4lPBLqeNwTqYq8LGy6NmVt6usCXSe262zvfc04BXq+d
	 5C0EUzJ4aqdFV5Id3z0JQgg7SlfVCyaYeEDQWY/AGb8EjxKzwHBY1M4w2J8GfVgG6+TZP
	 JcwjQfp3eCkUtONN7VCgZhYuWerUXY3dyTK/MefrLLBfXUHFpuIgMxlLZfFL+aLC/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsr+Gvzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA331606A32E;
	Fri, 18 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsr+Gvzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6151F000DB;
	Fri, 18 Dec 2026 15:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606335;
	bh=9aSgI6EAnKLX0TKvHdeE2xSQZjxXFAIpnG3uTLCreWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nsr+Gvzw6J7HBK394oG3qHr6nN9+bXxA8VkWM9NsDJpTz3fAWa8K1lcHcLYLBm2sR
	 iVg0n3ilVESHzNfUALjeWOyXdeoRrj7db9KG8W2l5dIGRfSdLkgC6RlFBiqduWvsj/
	 Cd9FYA6znXICPGcQRUZoHrH5vOqPdByJoxqSZpGK0Ca59yNoylFpPQUBKFDHTA/Wlg
	 SdzqHor9TbSZMzS+xC/L5NOvEbVEL2+2KnjJUQf88OI/lDlFcjlb9y0Gv+aCDKFmz9
	 dU1YtB5b6eEx+EFSYbOEh6e3VwYTu9ZX1S27bBj9q87HQ1mNWqAifn7FVa3JEcTuVe
	 0VVxk0takkVjw==
Message-ID: <sashiko-outbox-277983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] KVM: arm64: vgic-v5: Drop the vPE resident shadow
 state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261218145455.3631025-6-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-6-maz@kernel.org>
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
Date: Fri, 18 Dec 2026 15:05:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] KVM: arm64: vgic-v5: unpaired vgic_v5_put() after dropping
  resident flag
--

commit 3c3b2ac73c7a099dd4a39305bef8fcd10f19d38a
Author: Sascha Bischoff <sascha.bischoff@arm.com>

KVM: arm64: vgic-v5: Drop the vPE resident shadow state

This commit removes the gicv5_vpe.resident shadow flag and instead checks
the ICH_CONTEXTR_EL2_F fault bit in vgic_v5_put() to skip saving state
after a failed load.

> diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
> index 91810fbd99afa..c091be5c53722 100644
> --- a/arch/arm64/kvm/vgic/vgic-v5.c
> +++ b/arch/arm64/kvm/vgic/vgic-v5.c

[ ... ]

> @@ -1198,13 +1189,8 @@ void vgic_v5_put(struct kvm_vcpu *vcpu)
>  {
>  	struct vgic_v5_cpu_if *cpu_if =3D &vcpu->arch.vgic_cpu.vgic_v5;
> =20
> -	/*
> -	 * Do nothing if we're not resident. This can happen in the WFI path
> -	 * where we do a vgic_put in the WFI path and again later when
> -	 * descheduling the thread. We risk losing VMCR state if we sync it
> -	 * twice, so instead return early in this case.
> -	 */
> -	if (!cpu_if->gicv5_vpe.resident)
> +	/* A failed load still reaches vcpu_put(). There is no state to save. */
> +	if (FIELD_GET(ICH_CONTEXTR_EL2_F, cpu_if->vgic_contextr))
>  		return;
> =20
>  	kvm_call_hyp(__vgic_v5_save_apr, cpu_if);

[Severity: High]
Can vgic_v5_put() now run on a vCPU whose vgic_v5_load() never executed,
saving stale SYS_ICH_APR_EL2 state into cpu_if->vgic_apr?

Before this change, !cpu_if->gicv5_vpe.resident skipped an unpaired put.
Checking only ICH_CONTEXTR_EL2_F misses the never-loaded state where
cpu_if->vgic_contextr is 0 (both V and F clear).

An unprivileged user can hit this by racing KVM_PRE_FAULT_MEMORY against
KVM_DEV_ARM_VGIC_CTRL_INIT, since kvm_arch_pre_fault_allowed() does not
require an initialized vGIC and vgic_set_common_attr() calls vgic_init()
without locking vCPUs:

CPU0                              CPU1
kvm_vcpu_pre_fault_memory()
  vcpu_load() -> __vgic_load()
    !vgic_initialized() -> return
                                  vgic_set_common_attr()
                                    vgic_init()
                                      dist->initialized =3D true
  vcpu_put() -> __vgic_put()
    vgic_v5_put()
      __vgic_v5_save_apr()  <-- reads stale SYS_ICH_APR_EL2

Because SYS_ICH_APR_EL2 is never cleared on put, __vgic_v5_save_apr()
overwrites cpu_if->vgic_apr with whatever value remains on the physical
CPU from a previously run GICv5 vCPU, including another VM.  Userspace
can read that leaked value via KVM_GET_DEVICE_ATTR for SYS_ICC_APR_EL1.

__vgic_v5_make_non_resident() also executes for a vPE that was never made
resident.  Returning early when !FIELD_GET(ICH_CONTEXTR_EL2_V,
cpu_if->vgic_contextr) || FIELD_GET(ICH_CONTEXTR_EL2_F,
cpu_if->vgic_contextr) would prevent this unpaired put.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145455.3631=
025-1-maz@kernel.org?part=3D5
