Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336936;
	b=YvQgNrlklKs7FALTa1vcItUxHfa0U1nBHzSuowpuqXoWvj4/U0LdSeY55p0YbV0wsFNM
	 93lRNWUZkhEdTLp6uHoNzt8f2UR69epd5a5cHo6eYVTAKMI+mNHD/tnU/IRqM7Lq71Bym
	 t0FQXb3q6GoZsi5qaPjyNyQlPgotlhbqwwTQpr0w+hpKf95v1jcMXbYaxhMGU96An1Zoh
	 cQMf/OA2DIKRHAq9OsNBp7hd643Q+Hv5qMOmChyavEeflX9BGRUQTxPj/n7kxiCVvVHnG
	 KIAMS8b5td53LK0jsMcVUDW5ODdoK0ZDN9DQcRJUUruS/lNIm9caX8mHFtdTBujPZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gufq/rCVp/frGR4cVB0gN/xDim3+FCz9uC/ji2Asujs=;
	b=zbIlKqu1O4GsYpQSbQo8y0Wz6JK5WEGysgoCOwBKdy3EcROdLgpp59/WOKkYNN7ZY5ib
	 r5KV1MGXxhub6p3C/2EBTwJG1sYLg7EBZeKe+oq4lWmLd5XYelE5iqGbUkJVd1kuMM6fE
	 AxhKobpyHmHxXr+5d8Vyz+BGo8zNHJ/hLnIbD+jvi5na3cAzsumc1tLTxMKJx7JquQb/R
	 J6BZF2KjZpZ+rCwnjn/nl+aJB6SZs+hfKmIuJjlQShUkho2nA7ekc/DiDPb6AVJfxM3fy
	 IDD2CQiskebbnr6Q2WpJPP2cdfN7ZYRfT4D3hjsKJ2vorj+SSSeIhA0rdshnRkKGRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+hISny4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5465606A31F;
	Tue, 15 Dec 2026 12:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+hISny4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C33E1F00936;
	Tue, 15 Dec 2026 12:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336935;
	bh=gufq/rCVp/frGR4cVB0gN/xDim3+FCz9uC/ji2Asujs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g+hISny4UwmCTp+80WhGgUdwJNd5AAiIHw93qonz/jC99XCdTUrZXz9ivHZRL3P78
	 9xXqiZWctw3ysxKkY2s+b8kTbNzu+lCnqGNSPW6R7RW3MoxX0VKxWze8e/i2sMKUjg
	 3OlXY2s566ITXNXlOj3Sh8cFh02P9Njqbp4GBiV0/V7/HH+WuIVk1TIm0PfAI1UnU8
	 W7vzMlC3glO2N+aT8zKigfL0VxgmFVyt9HxjqCsLrdz52eZoV3WQYAT4bWTv8Xw8ik
	 E2JfOSmVDaekcdJyHI7gtABh4cQQiJy+6vtzzGtB01nHGQjh8CLT6eUg2WYwKOhhbm
	 YQBqm1/O4mGmA==
Message-ID: <sashiko-outbox-270566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Race a stage-2 TLBI with a
 shadow stage-2 fault
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261215-s2-fill-race_send_v2-v1-2-0f8d4bef3e4d@pereq.eu>
References: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
 <20261215-s2-fill-race_send_v2-v1-2-0f8d4bef3e4d@pereq.eu>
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
Date: Tue, 15 Dec 2026 12:15:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/kvm: l1_unmap_page() runs tlbi vmalle1is with
  HCR_EL2.TGE set
- [Low] selftests/kvm: uffd_thread() can desynchronize round semaphore
  handshake
- [Low] selftests/kvm: tlbi_beats_shadow_fault() snapshots reused_before
  too early
- [Low] selftests/kvm: unchecked aligned_alloc() return in
  FIXTURE_SETUP()
- [Low] selftests/kvm: unchecked pthread_create() returns in
  nv_s2_fill_race_test
- [Low] selftests/kvm: missing release-acquire ordering for runner.value
  logging
--

commit ef64a8cfe58a1075f0002c61e9339b2f4deaa5f6
Author: Dan Carpenter <dan@pereq.eu>

KVM: arm64: selftests: Race a stage-2 TLBI with a shadow stage-2 fault

This commit adds an arm64 KVM selftest that races an L1 stage-2 TLBI on
one vcpu against a userfaultfd-blocked L2 shadow stage-2 fault on another
vcpu, checking that the L2 never reads reused page data after the TLBI.

> diff --git a/tools/testing/selftests/kvm/arm64/nv_s2_fill_race_test.c b/t=
ools/testing/selftests/kvm/arm64/nv_s2_fill_race_test.c
> new file mode 100644
> index 0000000000000..571a1daf10728
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/nv_s2_fill_race_test.c
> @@ -0,0 +1,567 @@

[ ... ]

> +static void l1_unmap_page(void)
> +{
> +	GUEST_ASSERT_EQ(get_current_el(), 2);
> +
> +	/* The TLBIs by VMID use the current VTTBR_EL2. */
> +	write_sysreg(test_vttbr, vttbr_el2);
> +	isb();
> +
> +	for (;;) {
> +		GUEST_SYNC(0);
> +
> +		WRITE_ONCE(*leaf, 0);
> +		dsb(ishst);
> +		issue_tlbi();
> +		dsb(ish);
> +		asm volatile("tlbi vmalle1is" : : : "memory");
> +		dsb(ish);
> +		isb();
> +	}
> +}

[Severity: Medium]
Does tlbi vmalle1is here invalidate L1's EL2&0 regime instead of L2's
EL1&0 regime because HCR_EL2.TGE is still set?

aarch64_vcpu_setup() initializes EL2 vcpus with both HCR_EL2_E2H and
HCR_EL2_TGE set, and unlike l1_run_l2(), l1_unmap_page() never clears
HCR_EL2_TGE.  With E2H and TGE both set, KVM's handle_tlbi_el1() routes
tlbi vmalle1is to kvm_handle_s1e2_tlbi() instead of invalidating EL1&0
for TEST_VMID, leaving the IPAS2E1IS and RIPAS2E1IS variants without the
stage-1 invalidation step.  Clearing HCR_EL2_TGE with an isb() around the
TLBI sequence (and restoring it afterward) would target L2's EL1&0 regime.

[ ... ]

> +		if (READ_ONCE(u->armed)) {
> +			WRITE_ONCE(u->armed, false);
> +			sem_post(&u->faulted);
> +			sem_wait(&u->release);
> +		}
> +
> +		copy =3D (struct uffdio_copy) {
> +			.dst =3D addr,
> +			.src =3D (u64)u->src,
> +			.len =3D u->page_size,
> +		};
> +		if (ioctl(u->uffd, UFFDIO_COPY, &copy) && errno =3D=3D EEXIST) {
> +			struct uffdio_range range =3D { addr, u->page_size };
> +
> +			ioctl(u->uffd, UFFDIO_WAKE, &range);
> +		}
> +		sem_post(&u->supplied);

[Severity: Low]
Can uffd_thread() desynchronize the per-round semaphore handshake with
the main thread?

sem_wait(&u->release) is not retried on EINTR, so a signal lets
uffd_thread() issue UFFDIO_COPY and post u->supplied before vcpu 1 runs
the TLBI, leaving the main thread's sem_post(&self->u.release) pending
for the next round.

In addition, non-EEXIST errors from UFFDIO_COPY (such as EAGAIN) are
ignored while still posting u->supplied, which causes the main thread to
self-fault on WRITE_ONCE(*self->page_hva, REUSED_TAG).  Posting
u->supplied outside the u->armed branch also leaves an extra token on any
unarmed fault, skewing later rounds.

[ ... ]

> +		switch (get_ucall(r->vcpu, &uc)) {
> +		case UCALL_SYNC:
> +			WRITE_ONCE(r->value, uc.args[2]);
> +			WRITE_ONCE(r->reused_reads, r->reused_reads + 1);
> +			break;

[Severity: Low]
Can the main thread log a stale 0x0 for self->runner.value here on arm64?

Both r->value and r->reused_reads are updated with relaxed WRITE_ONCE()
stores, and tlbi_beats_shadow_fault() reads them with relaxed READ_ONCE()
loads.  Without release-acquire ordering (such as smp_store_release()
paired with smp_load_acquire()), the main thread can see the incremented
reused_reads before r->value is visible.

[ ... ]

> +	self->u.src =3D aligned_alloc(page_size, page_size);
> +	for (i =3D 0; i < page_size / 8; i++)
> +		((u64 *)self->u.src)[i] =3D OLD_TAG;

[Severity: Low]
Does this dereference a NULL pointer if aligned_alloc() fails under
memory pressure?  Checking self->u.src with TEST_ASSERT() or ASSERT_NE()
would report a setup failure instead of crashing with SIGSEGV.

> +	sem_init(&self->u.faulted, 0, 0);
> +	sem_init(&self->u.release, 0, 0);
> +	sem_init(&self->u.supplied, 0, 0);
> +	pthread_create(&self->uffd_tid, NULL, uffd_thread, &self->u);
> +
> +	sigaction(SIGUSR1, &sa, NULL);

[Severity: Low]
Should the return value of pthread_create() be checked here (and for
self->l2_tid in tlbi_beats_shadow_fault())?  If thread creation fails,
the test stalls for ROUND_TIMEOUT_MS and fails with a misleading fault
timeout instead of reporting the error immediately.

[ ... ]

> +	for (round =3D 0; round < variant->rounds; round++) {
> +		u64 reused_before =3D READ_ONCE(self->runner.reused_reads);
> +		u64 aborts, end;
> +
> +		/* Make the page missing again and let the L1's stage-2 map it. */
> +		WRITE_ONCE(self->u.armed, true);
> +		ASSERT_EQ(madvise(self->page_hva, self->u.page_size, MADV_DONTNEED), 0=
);
> +		WRITE_ONCE(*self->leaf_hva, self->leaf_desc);
> +
> +		/* The L2's shadow fault has walked the L1's stage-2 and is blocked. */
> +		if (!sem_wait_ms(&self->u.faulted, ROUND_TIMEOUT_MS)) {
> +			TH_LOG("round %d: the L2 never faulted on the page", round);
> +			ASSERT_TRUE(false);
> +		}

[Severity: Low]
Can snapshotting reused_before before madvise(MADV_DONTNEED) let a
leftover HVC_REUSED exit from the previous round bleed into this round?

Once a round observes a stale mapping, l2_thread() may still increment
self->runner.reused_reads before MADV_DONTNEED unmaps the stale entry.
The next round then exits its wait loop immediately, falsely bumps stale,
and can arm the following round while vcpu 0 is still retrying the fault.
Sampling reused_before after sem_wait_ms(&self->u.faulted, ...) ensures
l2_thread() is blocked in the current round's fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-s2-fill-ra=
ce_send_v2-v1-0-0f8d4bef3e4d@pereq.eu?part=3D2
