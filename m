Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014832;
	b=d/dR7qPVxpzt8kXCzoa0rGzhFbrlug2w5f8N/Zk+uj9p3wkGU6pel8aLfO8xUqyAEQM4
	 A0gog8409uPQNLKabPs18fDpcc3pIA9trDP9G9YXrKwUMmm1ryPAbBSXb9W7qe+GtKtQ8
	 VKy+NgKxNY6GlO/kPvtHuBmpAAnfpzjPwiTeKy6hv1jfpn/wZJLuYcP61Q5AXIZ56S9Hw
	 sVakmZHrjBvckMBiUQq19R1U1aVQ5COV47DmNaaKYG86b9z7JTYMeM2uoDhExDkwswq45
	 Kqak0mX9HYN+YK0w1BeFvrdwDer8H5b9XbGFgZAKxHQH5kblgIYU5IbvPGFtpCLp7Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K/OZT4/NAw/nF5z7Bew9pli4AVQjzgqpcsHmZJuyrFQ=;
	b=cRwGnXo5KYd29EH72nGr559+BjZ3gXbXX09Jv8pBXyyO5QaBNeSiYS5JlOAZRI3FTiD2
	 qCgjYuaKeR3jdHGwFw/PorQa7BzjFCJ2LfeDtmviRZ+Q0638ppAP3S2oE7Sfgq25JN5fN
	 nUtdD4MI06B0Eq1gcE9WNhT/FRrMcXd+cw+gYVlME3ji3U4/jMLfwSF2Ucu0idpFbMHwE
	 88Mu6khnc4fu+5k0NJa9+ayVR4z+GPFmlLcScaD2tx8EMG4Zz2VqNM7AdIvPNZRVz/3oz
	 Db0XgZxNdOSrZ64Wnk4SoPV7vpruXKFUTKIFslkNLqL5jLuWr/XR+gyrx/Fkaa84ZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4FbJm38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AC3606A31A;
	Fri, 11 Dec 2026 18:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4FbJm38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACFC91F01562;
	Fri, 11 Dec 2026 18:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014832;
	bh=K/OZT4/NAw/nF5z7Bew9pli4AVQjzgqpcsHmZJuyrFQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4FbJm38a6f9k0RVkCPW9x83isN0TWWabg9FPZJnN77sQSGPnxNHfhspj8n5DaGtn
	 xodfT3slAQAN+CQout1VjMW0Q9SUEkB2zTEK/45Qa88hdJkoJjeTnieZjylSPGoH9e
	 BwFDu2Ro0E2Iok3UZnUHzxLF0qM5QrVONbJhOETp85aml7Kucnbk72VxGWNSY85SFk
	 CzqV9AnKIcQB6ff53geYIZtFdFXM0UzGksHhGJVA0WU7jm92RwIdLcxEhGcqdf5S3X
	 6Fbo2pUTpvZnP5+3AoSa4dCdAbK5EdvFZX2Yx7ozoZuC0iopUw8LGgHjUPBEqjcXoK
	 khZd2g9ktziTw==
Message-ID: <sashiko-outbox-264319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/31] KVM: arm64: Add initial scaffolding for
 Partitioned PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-12-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-12-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:47:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] KVM: arm64: kvm_vcpu_pmu_guest_counter_mask() duplicates
  existing helper
- [Low] KVM: arm64: unlocked plain read in
  kvm_vcpu_pmu_guest_counter_mask()
--

commit ba3883b866c77cc9379d74578b282f035f16eb4a
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Add initial scaffolding for Partitioned PMU

This commit adds the initial Partitioned PMU helpers in
arch/arm64/kvm/pmu-direct.c to check support, toggle the per-VM
KVM_ARCH_FLAG_PARTITION_PMU_ENABLED flag, and compute the bitmask of
guest-reserved hardware counters.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> new file mode 100644
> index 0000000000000..b1c180ae79d9d
> --- /dev/null
> +++ b/arch/arm64/kvm/pmu-direct.c
[ ... ]
> +static u64 kvm_vcpu_pmu_guest_counter_mask(struct kvm_vcpu *vcpu)
> +{
> +	if (vcpu && kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		u64 mask =3D ARMV8_PMU_CNT_MASK_C;
> +		unsigned int guest_counters =3D vcpu->kvm->arch.nr_pmu_counters;
> +
> +		if (guest_counters > 0)
> +			mask |=3D GENMASK_ULL(guest_counters - 1, 0);

[Severity: Low]
Can this plain read of vcpu->kvm->arch.nr_pmu_counters race with
kvm_arm_set_nr_counters()?

Once later patches in this series call kvm_vcpu_pmu_guest_counter_mask()
from vcpu_load() -> kvm_vcpu_load_fgt(), a pre-run KVM_SET_VCPU_EVENTS
ioctl on one vCPU can read nr_pmu_counters without kvm->arch.config_lock
while another vCPU updates it via KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS:

CPU0                                CPU1
kvm_arm_vcpu_set_events()           KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS
  vcpu_load()                         lock(&kvm->arch.config_lock)
    ...                               kvm_arm_set_nr_counters()
      kvm_vcpu_pmu_guest_counter_mask()
        read nr_pmu_counters (> 0)
                                        kvm->arch.nr_pmu_counters =3D 0
        GENMASK_ULL(nr - 1, 0)  <-- data race / reload underflow

Besides triggering KCSAN, a compiler reload between the > 0 check and
GENMASK_ULL() can see 0 and underflow guest_counters - 1 to UINT_MAX,
causing an out-of-bounds shift in GENMASK_ULL().

Using READ_ONCE() here and WRITE_ONCE() in kvm_arm_set_nr_counters()
would avoid the data race and prevent the reload.

> +
> +		return mask;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can this reuse kvm_pmu_implemented_counter_mask(vcpu) from
arch/arm64/kvm/pmu.c instead of rebuilding the mask?

Both compute the same bitmask for the cycle counter and event counters
0..nr_pmu_counters-1, and kvm_pmu_implemented_counter_mask() is already
declared in include/kvm/arm_pmu.h under the same guards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D11
