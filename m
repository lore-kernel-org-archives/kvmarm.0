Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439156;
	b=Znj2VNzP5vAls+I3PlAA5uHGQSf4cTGjBIk8KVltBF6DfnEizdy849iIo5KHb7SmZWf5
	 Otvh5W6nfEzZyhmoeRHUT4vxct9poQjE+/fLQBX10KpJncFN4xmzLZ+y8T63V1GywUjE3
	 rB3yORSi4Zda48/6+PwXu4iG2q9TrrtHREpq5UWPlYxcQtB4n86bGo1I7iO4lBTcwebEo
	 uNcddoUJNNwG0D2sQGP9oOp9n2K/o9E+2/pZJK3h7PMeW1+/y88Vf5+W49Xcwo4rc6Sd0
	 4faagguwzaEOTEZLN1BweIQrw2e08sD983yHY2+wZFomVDOlGGo0fD/J+1T3FcKJFYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5gTk4ZOXhUaQem2lmsPQkKXXAGZHhZ+B0RP3wETOt6o=;
	b=sAIhcUZHo1pCyEy+JlYk2tNu/MskB+TWVDNZM8pY0ZWctviJ/oSQkXnVHmkoaAT7UnHy
	 voH2wHoulZ075kxvUq96ZxY/4x4QBh4MhcdtxjOhPJrarl8l34J2dtg2gYLzzrXLlGK9y
	 6D4ntRZpHGF+NYzo3kiVxUXO2ijzJzBRSsCFZEYnZf9rNzREl1S+dumrsf0V9M2p3EXWg
	 D5zMjAQMEujoaW3VtkBgLLpnXtTIynXdFgEG6TM2Wlv/WZoCHaBOJj/r56+9VljYdfAuf
	 VUTgzvNi+jlecP2foQHM1LfNZReOdSgBe++995bnr8yCZ0lt6+2Hj7XPVl3hySITRGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AC/gMqws";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2370606A31D;
	Wed, 16 Dec 2026 16:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AC/gMqws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C85A1F00936;
	Wed, 16 Dec 2026 16:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439156;
	bh=5gTk4ZOXhUaQem2lmsPQkKXXAGZHhZ+B0RP3wETOt6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AC/gMqwsESzrv0RiQ4WF0badPKQZQ8rkshVRIlvq5HfYBDqijDaCpO2qouCZ3NsW+
	 uA8jmcd+pc2jPjK7X4NQs+/+mYEWgBLULxvAomAMysDLkHE+7aJFI2D9liC/4jSX4g
	 kjTQTd/duV3dyGhRaHcWo5fY5/jmjSWwj/L0iZW1Hz4vxLxlGlU7g5Ydzh8VF2Lj4m
	 Vk4YlpfJ57q1Rc61kq2zVke2C56vM/DQ3yHwRjs9mlQ9KOyRpwwod6APcC4UkFnX+S
	 LHkuFdpeUeAEKDnrM9QjFrr3+XUZ/+Dyj5hVqZtJ/49w+muLz9hRYd6NLxq4TdWP/5
	 HYbJYmfEYh4sg==
Message-ID: <sashiko-outbox-273494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/12] KVM: arm64: CCA: Destroy RTTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261216161749.161009-8-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-8-steven.price@arm.com>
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
Date: Wed, 16 Dec 2026 16:39:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: realm_destroy_rtt_level() assumes shared RTT entries
  are non-live
--

commit 364f6a46ccdfa11c9d53bfa856e79c4295d42234
Author: Steven Price <steven.price@arm.com>

KVM: arm64: CCA: Destroy RTTs

This patch unmaps a Realm's protected stage-2 IPA range during teardown and
walks the Realm Translation Tables to destroy non-root RTTs before destroyi=
ng
the Realm Descriptor.

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index f9daec04ab1e5..dd518aed5cd06 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

[ ... ]

> @@ -147,6 +171,115 @@ static int realm_create_rtt_levels(struct realm *re=
alm, unsigned long ipa,
>  	return ret;
>  }
> =20
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)

[ ... ]

> +		case RMI_ERROR_RTT: {
> +			int err_level =3D RMI_RESULT_DATA_LEVEL(ret);
> +
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			if (err_level < level &&
> +			    !kvm_realm_is_private_address(realm, addr)) {
> +				/* A shared block has no child RTT to destroy. */
> +				next_addr =3D ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA space,
> +			 * after protected mappings are unmapped. A block mapping
> +			 * in the protected IPA space is unexpected here.
> +			 */
> +			if (WARN_ON(err_level !=3D level))
> +				return -EBUSY;
> +			if (WARN_ON(level =3D=3D KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr =3D ALIGN(addr + 1, map_size);
> +			ret =3D realm_destroy_rtt_level(realm, level + 1, addr,
> +						      next_addr);
> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed, retry at this
> +			 * level.
> +			 */
> +			next_addr =3D addr;
> +			break;
> +		}

[Severity: Low]
Does the RMI specification consider unprotected (shared) RTT entries to be
live for SMC_RMI_RTT_DESTROY?  This rests on an RMI architecture detail that
could not be confirmed from the kernel source.

The kernel-doc for rmi_rtt_destroy() in include/linux/arm-rmi-cmds.h states
that no entry may be in ASSIGNED or TABLE state without distinguishing
protected from unprotected entries, while kvm_realm_unmap_stage2_all() only
unmaps KVM_FILTER_PRIVATE.

If the RMM does treat shared entries as live, closing a Realm VM with a
shared block mapping below KVM_PGTABLE_LAST_LEVEL causes the level + 1 call
to skip the block and return 0, after which the parent sets next_addr =3D a=
ddr
and spins forever while holding kvm->arch.config_lock.

For a shared page mapping at KVM_PGTABLE_LAST_LEVEL, realm_destroy_rtt_leve=
l()
would instead hit WARN_ON(level =3D=3D KVM_PGTABLE_LAST_LEVEL) and return -=
EBUSY,
aborting teardown and leaking the remaining RTTs and root RTT pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216161749.1610=
09-1-steven.price@arm.com?part=3D7
