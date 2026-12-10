Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892287;
	b=aZS0MD/KBTrRLWHgr80utwOgFBA4vPIhu7NyaSro3E9iBCwpy8IQKlmnveSW3DaD31WM
	 qJ5IlOmk7fF2I3IcvUQ94KMbBinwgl4swcvT7Z1EhH6ey1kq/wgcupXgtb4oRuYlgcT6I
	 SKyvtpA+gZ+Zr+LyXCuqgjJ/gFIEZNWVeU3l2qOTonHp7i8jDxUXyNp2dfCyBqhpyAyr/
	 hzsrTW68F0tRWoORUcBeKetH6Jg2d9wbwI4iq3+KulpvJcQid81Xd888TDC/FNory8Xdf
	 hJz9hOAT+Aqkb25ZcJRfNxTnNv7qaj8mOOuFhEu0sI3IJINC6jpKMxUGfNdDA80aU8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eBQn3h+TNgg+tqxhd9+BljloyegNMjz8MHl69eFDyOE=;
	b=vEUVEVS52tix6ay+GluLyCIS7gm7vpZMtPJjRR+M6ZG7wFYEqUdAWb5Cp9No8N3chpO3
	 x2fcRxScVPIj+YgocKU2LR7IpTK0JuZ/+BuOZ7hbjcQy3R8D0e6QaNKnE4BGz/QDX5Kn0
	 rOmEjeDHZAuiqhyg88fFo3TT+Gv7lnLlV/NXKyySxISXDVrnb2u32rW81TZEID/mVmzZV
	 GM07YbTVCXAXA9DZWgazV64XZw4jBebA1H/L2UQqGDfvonoS9dP6DpJz0B6G+jHS2cagP
	 qPxWrsnGpToJteinB1d1R8Op5L0tiL9oU6q8UJS/cZQht6yH5kEBIN9QuFUyNfe/rew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCdfdzBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AFD606A33A;
	Thu, 10 Dec 2026 08:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCdfdzBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29CF01F00936;
	Thu, 10 Dec 2026 08:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892287;
	bh=eBQn3h+TNgg+tqxhd9+BljloyegNMjz8MHl69eFDyOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gCdfdzBATao8znS0W5+0gml/95V2FYpQQonj2fsnVoref4YZBUIw5R/i90jogSKfa
	 +xv8SItkZPIokvqr2J1qD9qEZWfgomDSmRphuDOyk6l5b8fUULLJmK/+8Z7VJ1zL/3
	 O73oWWGW+Otn8IdaflZZ9vMkIDyXSCt/w+8wEUsznesKpCT0AZDp5Y3HrHqerGhTD+
	 eh5Z7fBVcbYpfAjCG7X5i3kQF2lFGreuOxFGP338AZHNNz9l+MHxPhBfIAgIpvDUv1
	 oBjTZChL2336ko7DtdKxdg6ucj4/Tr+mvHDp2QM0F6RF9qGfV8ckVkMC0wns7NZQrg
	 sGwSTjfQELd2A==
Message-ID: <sashiko-outbox-260561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/18] KVM: arm64: selftests: Inject an abort before
 a vCPU's first run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210083513.2257593-2-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-2-fuad.tabba@linux.dev>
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
Date: Thu, 10 Dec 2026 08:44:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: selftests: omit SError pending check in
  test_sea_before_run()
--

commit a04bb44e7c1072e885164558829abf8524368987
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Inject an abort before a vCPU's first run

This commit adds a selftest case in external_aborts that injects a
synchronous external abort before a vCPU's first run and verifies that
the guest takes the abort at its entry point.

> diff --git a/tools/testing/selftests/kvm/arm64/external_aborts.c b/tools/=
testing/selftests/kvm/arm64/external_aborts.c
> index 1a858d0d82968..1a5a5d65ef012 100644
> --- a/tools/testing/selftests/kvm/arm64/external_aborts.c
> +++ b/tools/testing/selftests/kvm/arm64/external_aborts.c
> @@ -113,6 +113,26 @@ static void vcpu_run_expect_sync(struct kvm_vcpu *vc=
pu)
>  	__vcpu_run_expect(vcpu, UCALL_SYNC);
>  }
> =20
> +static void test_sea_before_run_guest(void)
> +{
> +	GUEST_FAIL("Guest ran before taking the injected abort");
> +}
> +
> +/* Test that an abort injected before the vCPU's first run is taken at i=
ts entry point. */
> +static void test_sea_before_run(void)
> +{
> +	struct kvm_vcpu *vcpu;
> +	struct kvm_vm *vm =3D vm_create_with_dabt_handler(&vcpu, test_sea_befor=
e_run_guest,
> +							expect_sea_handler);
> +
> +	expected_abort_pc =3D (u64)test_sea_before_run_guest;
> +	sync_global_to_guest(vm, expected_abort_pc);
> +
> +	vcpu_inject_sea(vcpu);
> +	vcpu_run_expect_done(vcpu);
> +	kvm_vm_free(vm);
> +}

[Severity: Low]
Should test_sea_before_run() call vcpu_assert_serror_pending(vcpu, false)
before kvm_vm_free(vm)?

Since commit 49664cd0b1db ("KVM: arm64: selftests: Check the pending SError
state in external_aborts"), every other test in external_aborts.c checks the
pending SError state after running the guest.  Without this check, a spurio=
us
pending SError left after injecting an abort before the first run would go
undetected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083513.2257=
593-1-fuad.tabba@linux.dev?part=3D1
