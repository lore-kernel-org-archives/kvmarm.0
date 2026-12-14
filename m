Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242237;
	b=ALUpKih+UmjIcRMPFzu4T4v2LOw7yshOlaydbiIhISw6j6T7GL1tCNkDneAsJCF7g+rf
	 Dr45Pqy2SBFe5tdONL3P7ApYE1fJAHgKJdhuMRdkyMUTnZZmFBmy5WO764wkHvSOESE5/
	 +f16hwn9EWP1kPlXTZfZQuTnGYFmrR3JxNjQS0DsevpiCldG3ed4MGB15KQvw2I7mv/cS
	 4mfC+HzVefYQmIBkrlOJ+jm6fMPLhoboANwuzrR/AiY79Ubdtqld59OFoQMzlfVxjbCcw
	 qu4Ezthh/NiRohzgayYamSDCh9VufSKdjPUvyhJq6lLFzZQetz+dPZs+MirEIOn6j8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vkz6gFVJG61lfNZofSkdZ7mt6BI9MYKXVbO6X03+uBw=;
	b=ADngNkQfpb1uSnF5Mqp3atu0Ezncg1DqsXCDL0zSS4Hud9rXB/NnJ8HIAhhZJETpd0aB
	 Cb6CU9DVeruwy9/Gk7ZdtMpNzcbw9K+ZoY0/CMh874dLTfMHlijXW+Sy0QjBu+9MsTT55
	 0Nhh7BHq3yn0uAzDfJLN4X01TLuHRTzVlcoqIVY360S5irOaWg9q/mfbOWDoxexeXKKf/
	 JEWkXfykEldUYAChKQtgwM2e6Ixgm5gBAdEx+CIDdRl5ZTjUydtP0JrbGirVevdPXOSE2
	 jS0eWdb1bsMH/Isi4w+NyVlhCBhDZMi3u5IIurplJHs+Bm6Frmw8T4t1Kg78YH7oIPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhzUI9Rk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E15606A330;
	Mon, 14 Dec 2026 09:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhzUI9Rk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 083641F01566;
	Mon, 14 Dec 2026 09:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242237;
	bh=vkz6gFVJG61lfNZofSkdZ7mt6BI9MYKXVbO6X03+uBw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZhzUI9RkIUKgV+/hbcBAcOcgjxX6hTYQeDuRfmTeDBBfSbzjy0Os32CyyGqJvGKeO
	 2D21VH7SGCtD1ToMFlK1+vpIBjQGVREVFGofPunNMeJcx8kioDNVp0pIneFKG6KEWt
	 UEjkvtHYOm/AsuYUvx46VUYqph58We9CeXyjzzt2NUkTFiQtqyQ6R+PhHrk1MSYalP
	 FxbbkdGl6K7Xs9jChmvD0QVnLsO5tzkDrYsBz9J0c93nlhc0HEe71B7XqSoaJQOjrJ
	 3CPKaV9c5DztNWqNW/cXG49VJuJGNO1OPpi4g4TiuJYfHl/mPD5Rv7DIchXoPwvdLQ
	 37DFGVq0wY6kQ==
Message-ID: <sashiko-outbox-268246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/18] KVM: arm64: selftests: Add pkvm_exceptions
 debug and SError test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261214093625.3652669-17-fuad.tabba@linux.dev>
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-17-fuad.tabba@linux.dev>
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
Date: Mon, 14 Dec 2026 09:57:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: selftests: off-by-one step guard in ss_handler()
--

commit cd3f7da81f1760580645c1043a7a386ea3a71ba6
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_exceptions debug and SError test

This commit adds a KVM arm64 selftest for protected VMs covering hardware
breakpoints, watchpoints, single-stepping, and virtual SError injection.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_exceptions.c b/tools/=
testing/selftests/kvm/arm64/pkvm_exceptions.c
> new file mode 100644
> index 0000000000000..b3fa56a84a10f
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_exceptions.c
> @@ -0,0 +1,227 @@

[ ... ]

> +#define NR_STEPS	3
> +
> +enum { CMD_INJECT_SERROR, CMD_CHECK_SERROR };
> +
> +extern unsigned char hw_bp, ss_start;
> +
> +static volatile u64 ex_pc, ex_addr;
> +static volatile u64 ss_addr[NR_STEPS + 1];
> +static volatile int ss_idx;

[ ... ]

> +/* Sets SPSR.SS so that the next instruction is stepped too. */
> +static void ss_handler(struct ex_regs *regs)
> +{
> +	__GUEST_ASSERT(ss_idx <=3D NR_STEPS, "step %d past the stepped range", =
ss_idx);
> +	ss_addr[ss_idx++] =3D regs->pc;
> +	regs->pstate |=3D SPSR_ELx_SS;
> +}

[Severity: Low]
Is the ss_idx <=3D NR_STEPS check in ss_handler() off by one?

The three stepped instructions populate ss_addr[0..2], leaving ss_idx at
NR_STEPS (3).  Allowing ss_idx <=3D NR_STEPS lets a spurious fourth step pa=
st
msr daifset, #8 write to ss_addr[3] without failing, and guest_single_step()
never checks ss_idx =3D=3D NR_STEPS, so that extra step goes undetected.

Sizing ss_addr to NR_STEPS, checking ss_idx < NR_STEPS in ss_handler(), and
asserting GUEST_ASSERT_EQ(ss_idx, NR_STEPS) in guest_single_step() would
catch this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093625.3652=
669-1-fuad.tabba@linux.dev?part=3D16
