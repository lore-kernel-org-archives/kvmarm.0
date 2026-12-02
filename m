Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222097;
	b=VYpc0q2+SQNY3ryOAwEkh9TUok6f56ICiV1/G5cweuwnI3TXHOlJ5+mLvYMKLwnPX/92
	 iwwI80iv6g3ynsXXhoCs5zoAzmRrbC9D8gQ+IBWZnt//+uaJgpimh6ZbvFlILYF+ksvDm
	 Ob3L1PWC8iyLVS/nYcz650ArPg7gIlcBz/eEcTWl2Js7Ev6sf7ang/Lb7YzlLxZZxn8z5
	 W5R9bCJOT8vFlQ2pCuJz8I1ss2SBHCHcuecHxxLuNsoGLuXoPpbNT9t05mhcZ66SmNif4
	 VifSQswGOyq3sekJwBktbNHkeVAwA2E5VDk1gbUJewSs5iD8Ge4Kc1glFu/kKbzuDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/wRoQKzEmWPnTdNTId1Gv43sloZPgD4TLm6l5u+SvjE=;
	b=LK3LZG/7BZI/CbtX4tMewN1Ydcd9SuOLWvkpZevFRBybA45GlE4Awyj9Mq474lflFEkk
	 hMNCd2hbWrk/t18hgKzqIwkqzjYXmOi7Yx9iuu8Wgi78VEqwQNxrLuM79GvNm8uFVpKLQ
	 lGrSahehfr6EHYgn2VmtaBXos0oR3Lv6E6XVFy5rwIIipbUFFjAyWbABX+XV+/sNl2jqZ
	 C3UKUrX0xVl44iIG5cSJRcmzbysHuoOOQFff9jy6ik1t3VAhwam6cK1+nZQPLokjVfoxk
	 kQ6C3jeEHWpQxoxrUUmVoOCmjfHjo3LWzWY7bfc5dG4j0AfENC9CRZg+EhVeTNtDh5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPMWdy+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F008606A322;
	Wed,  2 Dec 2026 14:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PPMWdy+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD7E1F000C1;
	Wed,  2 Dec 2026 14:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222097;
	bh=/wRoQKzEmWPnTdNTId1Gv43sloZPgD4TLm6l5u+SvjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PPMWdy+z95qrShm9N1Sn/HIoxO1Nw7yzE/B4IGVMN5a/kBpePmehYIIy5cxcsNNE6
	 uVWz3Z0tyPAdZRXVi17c+JrCEQtv5rNvRQgngSWnR1yU9+us4cpnwZcfvwiuXcphwC
	 Ko9vKSm2Hi+26q1tLFRnebdkjNFMc/a0DKLoi1CJAaDURnxP13k3xRf6S/Bh8h28q6
	 C1gZz4I0A+otu/BmvIeKE7ELGXEYd/OnXkFIPUm6bA/9DSdvpfb+wyST0ZHiPzGhtM
	 UcNwTjguJvnAFkw+oX58VNvetsTu6Bj4tEzEB4dJ2J1YLD2MElPLhuW7/9MzJ47f57
	 Kq/lz/ol5a4xQ==
Message-ID: <sashiko-outbox-245965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] KVM: s390: arm64: Integrate guest timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steffen Eiden" <seiden@linux.ibm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-s390@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261202-smccc-v1-10-48340e2737b6@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
 <20261202-smccc-v1-10-48340e2737b6@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:34:56 +0000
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
- [Low] KVM: s390: arm64: duplicate sae_block.gpto store in
  kvm_timer_vcpu_load()
--

commit 2c2f682fb98375d172d67f251dc234fab2444a6f
Author: Steffen Eiden <seiden@linux.ibm.com>

KVM: s390: arm64: Integrate guest timer

This commit hooks the guest timer into the vCPU lifecycle and resets both
timers on vCPU reset.

> diff --git a/arch/s390/kvm/arm64/arch_timer.c b/arch/s390/kvm/arm64/arch_=
timer.c
> index f5b486afc2ad7..f30e6bab3f0c7 100644
> --- a/arch/s390/kvm/arm64/arch_timer.c
> +++ b/arch/s390/kvm/arm64/arch_timer.c
> @@ -173,6 +173,8 @@ void kvm_timer_vcpu_load(struct kvm_vcpu *vcpu)
> =20
>  	kvm_timer_unblocking(vcpu);
> =20
> +	vcpu->arch.sae_block.gpto =3D vcpu->kvm->arch.epd;
> +
>  	for (int timerid =3D 0; timerid < nr_timers(vcpu); timerid++) {
>  		ctxt =3D vcpu_get_timer(vcpu, timerid);
>  		ctxt->loaded =3D true;
> diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
> index cbc760043a45b..7964848f37dda 100644
> --- a/arch/s390/kvm/arm64/arm.c
> +++ b/arch/s390/kvm/arm64/arm.c
[ ... ]
> @@ -263,6 +268,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cp=
u)
>  	lasrm(&vcpu->arch.save_area);
> =20
>  	vcpu->arch.sae_block.gpto =3D vcpu->kvm->arch.epd;
> +	kvm_timer_vcpu_load(vcpu);

[Severity: Low]
This isn't a bug, but kvm_timer_vcpu_load() sets vcpu->arch.sae_block.gpto
to vcpu->kvm->arch.epd even though its only caller, kvm_arch_vcpu_load(),
already does the same assignment on the line right before calling
kvm_timer_vcpu_load().  Could one of the two assignments be dropped?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-smccc-v1-0=
-48340e2737b6@linux.ibm.com?part=3D10
