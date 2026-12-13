Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157143;
	b=iWpBg47wkJaP9U9vQMiVL4mEcCZzAyj6qQePQUB5/Cn+leMkgVEtOJmK+HL1/2s0IZam
	 35a5lEoUTcwdUAKdyQb9Rh+AZ53+jZOilC0nW5lH5Z8u6Hhin22xryxClAlMUj3kL7DHo
	 py53hZdY3fa4acPgpXzW92gE2L+azhh7e3PDw1+M19NHD2XGi1+wGL0B61aWEPeDV3YNI
	 mWZCi3kQKKvV3DLBtL4ifFKvKgb29WSWLK2zpnp82UXg/yYc318xiaedTaxltGTeKzuGT
	 qyoR85RRbxLwUSrlkQpTJp3na+88i/G+oblsdXe3BtTGPDMQ+NU+wPTXa8P4PUhVVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=av2/fgItIrbYczAaHQoJ2SIx0fm2wMfAeEJIu6qg+DI=;
	b=gfArgXAA1F4V3Y34jSTa7KQeyZ2PgwP8mgY5arm+hohgxdZF2HSVIgFWt2NmSWcDO2GC
	 buE2XrxbR5fOR+2FYhcPQCkqGQnPO1apNUGOKkG1+XSZ2kzijUIDi2mF13qMrni3gOjFK
	 IKrIamcVFpws8xpNQfM3YgT+58+oLtQHIa9GgTlbQFo9+/YdXeG1HXT4NgJRsTSP82j/8
	 4D9R4GgTsrzUVOp6CCyWmVuVW4c4WmXnKLeH9OS8UI6CR7LfVF/z/1QYPqU/TRhqF17MV
	 5YDEKKJmgw/VioopPum7NkM4kBMdZOZAi4IYKw5B57pOXrarGTL5vDJPwHj4W/rkHsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUssRdrF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CD9606A695;
	Sun, 13 Dec 2026 10:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUssRdrF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0BC71F00936;
	Sun, 13 Dec 2026 10:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157143;
	bh=av2/fgItIrbYczAaHQoJ2SIx0fm2wMfAeEJIu6qg+DI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dUssRdrFWB+xmnVrdwOZpUsBjZ3UCb1RIRzxuRWDgR7uNyBGOd9gDyRgiV+y5gF7v
	 z9zNQAwbPYuKD9gjnpdkIJwSKkqjTHjZ7hlg9Oz+7kTYIQrpIo1xLGltulKQjhQ8aA
	 x8gUE1bLX/IBsFCXk6nBePGnwJ0FJjgv9zH3miWiL/DJYtuhaDBBvT6CPj7UPifThQ
	 0yzYxzuzKGfwolgQoOwVp+LmKxd4CO2I8PCwAabIhdulBReRP3e90qMIlb2reOB8hs
	 IQAAH9sPwWWZtAmE/VSeg00V8BLfrWd85HSpjufgNTnJOyrhhcswV8KHAWSPL3jO20
	 wPk9U4p8tN2Og==
Message-ID: <sashiko-outbox-266625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] KVM: arm64: gic-v5: Leave WFI on an IRS reload
 request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, linux-rt-devel@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261213100043.741587-3-justin.he@arm.com>
References: <20261213100043.741587-1-justin.he@arm.com>
 <20261213100043.741587-3-justin.he@arm.com>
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
Date: Sun, 13 Dec 2026 10:19:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: data race on v->arch.sflags via
  kvm_arch_vcpu_runnable()
--

commit d919487c10405a8a6f8913641a3818b40479a3a1
Author: Jia He <justin.he@arm.com>

KVM: arm64: gic-v5: Leave WFI on an IRS reload request

This patch updates kvm_arch_vcpu_runnable() to return runnable when a
vCPU in WFI has KVM_REQ_RELOAD_GICv5 pending, allowing it to exit the
block loop and reload the vPE.

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index a148e80d0aef7..6b5587330ae79 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -966,6 +966,10 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
>  {
>  	bool irq_lines =3D *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VS=
E);
> =20
> +	/* Leave WFI to reload the vPE after an IRS enable change. */
> +	if (vcpu_get_flag(v, IN_WFI) && kvm_test_request(KVM_REQ_RELOAD_GICv5, =
v))
> +		return vcpu_can_run(v);

[Severity: Low]
Can this vcpu_get_flag() call introduce a data race on v->arch.sflags?

arm64 uses the weak kvm_arch_dy_runnable(), which calls
kvm_arch_vcpu_runnable() without locks from kvm_vcpu_on_spin() when a
peer vCPU traps on WFE.  While the target vCPU is blocking, it can
concurrently update v->arch.sflags:

CPU0 (target vCPU)                CPU1 (spinning vCPU)
kvm_vcpu_block()
  kvm_sched_out()
    WRITE_ONCE(vcpu->ready, true)
                                  kvm_handle_wfx() -> kvm_vcpu_on_spin()
                                    vcpu_dy_runnable(vcpu)
                                      kvm_arch_vcpu_runnable(vcpu)
                                        vcpu_get_flag(v, IN_WFI)
                                          READ_ONCE(v->arch.sflags)
    kvm_arch_vcpu_put()
      __vcpu_clear_flag(...)
        *fset &=3D ~(m)  <-- data race

Unlike __vcpu_copy_flag(), __vcpu_set_flag() and __vcpu_clear_flag()
perform plain read-modify-writes (*fset |=3D (f) and *fset &=3D ~(m))
without WRITE_ONCE().  Racing with READ_ONCE(v->arch.sflags) here
triggers a KCSAN data-race report.

Updating __vcpu_set_flag() and __vcpu_clear_flag() to use
READ_ONCE()/WRITE_ONCE() to match __vcpu_copy_flag() would resolve the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100043.7415=
87-1-justin.he@arm.com?part=3D2
