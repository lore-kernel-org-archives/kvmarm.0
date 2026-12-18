Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603224;
	b=mmF0ASldlnlbIppSM+B5LZhCdwTKcXFZ+wagFYfVlSED6kcZx+N/DJEkg178bftpsPaO
	 Ewf38nup6gohrE3zNDKAcMBTxmMGrxPaLGn6AVeX6t34TFwvBVqr/yQf7CGfDDc0TfUqv
	 U9FsPrq50kY4rlbMXXuPM/itSUrPS7uz9eaHLmQ1uQIuqH5weA0wxzDWQl1tA26yDFNUA
	 aBEkQjuMblwzQOBS4OEMSgvUGBTEWgBSwa6SebBfdXDJluWawRCz+sL/kYKa+fBo7rjIc
	 14VegLYmNnX3RilHvSZlqGbTzHrFFNwRe+kVYO2NFP4GYAdp1ZXJrWBN3v4m1iFjoow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=10TyAMBTI3odMuccWyD4i7ne9iC/rMa/jzItlyA837c=;
	b=sTDMFDOIYmQkdMjtKZvvJbhaoiwIEePZKY8TfUgo5z0x3D3a1RBox1UpENutK2QhqlDn
	 cqDeeS+lE3HL6RUeYMsRUJdMf2bLEpn/oHA3JJGnV2+HhKpXwhdmpkK6riDJE8nnSlYu5
	 OlWbX3Wni4qCXxUKytRBdFS6zRcbscYeYzuUrrZMopTkzyhf8CZ704XTaBTV6hWrR2XDm
	 3W2PCEJplaomsHW9wzp4mJRL0rw5NUn0tFLaL2vy2LVZEvGUnjamcUUZZAQiojmFK3UnZ
	 eyvx+5BG+pOSe9hBOq9TUL9Swz0NmNXfAn9igkqvwwpZSsrH2LvuoarXtZRVTLbbyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P30aMJYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8384606A32E;
	Fri, 18 Dec 2026 14:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P30aMJYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3181F000DE;
	Fri, 18 Dec 2026 14:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603224;
	bh=10TyAMBTI3odMuccWyD4i7ne9iC/rMa/jzItlyA837c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P30aMJYd0asQTs2cn9TLT5t0J8auYdIaW2jZtBcgszEaNdYe84PQM/Qs1rzE6VyzN
	 oRr1ure4Jpl8rxdb2Qlpf7ycE3g0HeUW3e0MvR1zaiNDfMNxqOsusj5jG2BK1LvM15
	 kXFA4Y+KX6nkMWbDGs79130KdMm0iy1VDirmPxWvtsGzjXdASjNUkgR7jmKV3EbfDi
	 JY0bOmtPeSmB/t1iI2CcR11esXkGt2vgXS8aENkjoicPKwde7yX4twoaUKC3HbX5Hr
	 pdNNIlPLBQClnPsHxmq1U0syhBiB3ht4CgwpisPLKI6AlnGKvJQYRTgoK4kHq/k/NN
	 CGF0mwN6TeWcg==
Message-ID: <sashiko-outbox-277878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: selftests: arm64: Test pre-fault -EINTR and 32-bit
 EL1 SEA before first run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261218140434.2101122-1-justin.he@arm.com>
References: <20261218140434.2101122-1-justin.he@arm.com>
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
Date: Fri, 18 Dec 2026 14:13:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: selftests: test_pre_first_run_prefault_eintr() silently
  skips -EINTR
--

commit 5a2fb245aef2e3b74fc51febf5b9b548e95f03fd
Author: Jia He <justin.he@arm.com>

KVM: selftests: arm64: Test pre-fault -EINTR and 32-bit EL1 SEA before firs=
t run

This commit extends nv_pre_fault_memory_test with pre-first-run tests for
KVM_PRE_FAULT_MEMORY with a pending SIGALRM (including before SVE
finalisation) and for KVM_SET_VCPU_EVENTS injecting an SEA on a 32-bit EL1
vCPU.

> diff --git a/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c=
 b/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
> index 00a669897df76..b8aa625dab8ef 100644
> --- a/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c
> +++ b/tools/testing/selftests/kvm/arm64/nv_pre_fault_memory_test.c

[ ... ]

> @@ -464,20 +474,206 @@ static void test_pre_first_run_set_events(void)
>  	kvm_vm_free(vm);
>  }
> =20
> +static void sigalrm_handler(int sig)
> +{
> +}
> +
> +static int pre_fault_with_sigalrm(struct kvm_vcpu *vcpu,
> +				  struct kvm_pre_fault_memory *range,
> +				  unsigned long delay_us, int *err_out)
> +{
> +	struct itimerval it =3D { .it_value =3D { .tv_usec =3D delay_us } };
> +	struct itimerval zero =3D { };
> +	int ret;
> +
> +	TEST_ASSERT(!setitimer(ITIMER_REAL, &it, NULL), "setitimer failed");
> +	ret =3D __vcpu_ioctl(vcpu, KVM_PRE_FAULT_MEMORY, range);
> +	*err_out =3D errno;
> +	TEST_ASSERT(!setitimer(ITIMER_REAL, &zero, NULL), "setitimer failed");
> +	return ret;
> +}
> +
> +static void test_pre_first_run_prefault_eintr(void)
> +{

[ ... ]

> +	if (!got_eintr)
> +		pr_info("Did not hit EL1 -EINTR window, skipping check\n");
> +
> +	if (kvm_check_cap(KVM_CAP_ARM_SVE)) {
> +		int feature =3D KVM_ARM_VCPU_SVE;
> +		bool got_sve_eintr =3D false;
> +
> +		pr_info("Testing pre-first-run KVM_PRE_FAULT_MEMORY -EINTR before SVE =
finalisation\n");
> +		vm =3D setup_test_vm(false, true, guest_el1_touch_and_done, &vcpu);
> +
> +		/* Unfinalised SVE returns -EPERM, so -EINTR proves early signal check=
. */
> +		for (i =3D 0; i < 512; i++) {
> +			struct kvm_pre_fault_memory range =3D {
> +				.gpa =3D TEST_MEM_GPA,
> +				.size =3D page_size,
> +			};
> +
> +			ret =3D pre_fault_with_sigalrm(vcpu, &range, 1UL << (i % 12), &err);
> +			TEST_ASSERT(ret =3D=3D -1 && (err =3D=3D EINTR || err =3D=3D EPERM),
> +				    "Expected -EINTR or -EPERM, got ret=3D%d errno=3D%d",
> +				    ret, err);
> +			TEST_ASSERT_EQ(range.gpa, TEST_MEM_GPA);
> +			TEST_ASSERT_EQ(range.size, page_size);
> +			if (err =3D=3D EINTR) {
> +				got_sve_eintr =3D true;
> +				break;
> +			}
> +		}
> +
> +		if (!got_sve_eintr)
> +			pr_info("Did not hit SVE -EINTR window, skipping check\n");

[Severity: Medium]
Can test_pre_first_run_prefault_eintr() miss the -EINTR window on fast
hardware and pass silently?

On an unfinalised SVE vCPU, KVM_PRE_FAULT_MEMORY returns -EPERM in roughly
a microsecond without faulting memory.  Sweeping setitimer() delays from
1 us to 2048 us misses the sub-microsecond window before
signal_pending(current) in kvm_arch_pre_fault_allowed().

Because both loops only log pr_info() and return 0 when -EINTR is not
observed, removing that early signal check still passes undetected.  The
non-SVE EL1 sub-case cannot catch that regression alone because a later
signal_pending() check runs after kvm_vcpu_first_run_init().

Since kvm_vcpu_ioctl() acquires vcpu->mutex with mutex_lock_killable(),
could a helper thread hold vcpu->mutex while a non-fatal signal is queued
to the caller so signal_pending(current) is hit deterministically?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140434.2101=
122-1-justin.he@arm.com?part=3D1
