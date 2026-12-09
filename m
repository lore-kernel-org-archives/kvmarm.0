Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807172;
	b=mIenjAqjZ19icxxCiXFudRjs3ZVNZHlylPH5aLE0pxGDCswBVdJe3oD5ZSZjCy6wzBoU
	 q55Bt+lwGG2oGPhUEzQG1iRPrtaHE/gaJsoOJ9VycvqzspX82j5ZvLJe13p6CWMk7V0Sj
	 Eb8+N60n0TWsNjKCt9AYFNINWGQgKmT/q6v8ggnRfVTsRVjAF6Rl4DMntVAwfuIJOFWBq
	 XTEtmc9ZunAMZj0dMmbrL0Ud8LlKOkSYrRoSwbY32zf4ylQ8es3nUxMYTePEm79Gig9Eu
	 FulzDZ7ueTHHxWk2Rsh9Fg0bmoyLYRZESvH6eUu9Fy35NJz9BtSbirHbS5aP3gzCs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x8Zeg3dY/6NShV2TVm3Ehhvc5g9DjvSgztH76UiqwCA=;
	b=CNB8Sj22s2weXj/pVMq3eTHDlFseR2mrp1VD0ZNw2XQqRQij2v5L/U02RPfnBQcOfGQT
	 XYr+9CwQ+8T0rhLTcp1wmMPtaWTnI+os6cq4mL9wf6N3kqblVaIXm7u7c1s0ql7Fpo6Ms
	 6EUgPaMdBsxEsInKh256i6diS5WLAJn4np4qZhz+QnoVuiax8uy9Vx5cY43dkaWRKmsH5
	 z9QsKLoMt2DZRzq/Z0C9f7ZSnlK+rqlFVueZuECgMY9rFdioQc95ZAat20Bj8g29Rgl8W
	 F2r/Fx3ehQ0XC3IHxwtxxzG48mkS76S8Pyg/6+gmfT8T0jedwu03bjQv6FJffIBf4AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WP2WMJhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CFD606A330
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 09:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WP2WMJhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5864A1F00936;
	Wed,  9 Dec 2026 09:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807172;
	bh=x8Zeg3dY/6NShV2TVm3Ehhvc5g9DjvSgztH76UiqwCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WP2WMJhLYoiVfbj49a2vov8Cu+C+UffgcO/onGio1pxy1eZSPPM/IZW0hik3ighFM
	 xdOYplSpuwa8lqw/VSODjnGckM/PZ45ZOkYwWvkC5m423e2BDLwm1xiyRj0hNAaHl/
	 Qf3wUFUg34E36MUsUAIdbILhl5qrRN7ZpPKBjTYN+LwKG6vEZMJ/LWsrIWSKgfIzuz
	 nrPk5RJKPm1n2AaJ5z4Go92KAZ/UIFBWf/WDzE29AkF23qjOA7xocnBp5iSPW3wIYH
	 YehEyjQaHoTYKsFhuVIYr+t3VdzAGWAdbKLHc2Zd1aGkJoFaYWejS9bO9O9M8Ixhv1
	 E+zqtUF73rP5Q==
Message-ID: <sashiko-outbox-258336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261209082612.248647-1-fuad.tabba@linux.dev>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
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
Date: Wed, 09 Dec 2026 09:06:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] KVM: arm64: unkillable mmap_write_lock() across
  pin_user_pages() retry
- [Medium] KVM: arm64: protected_pkvm_mem_abort() retry misses
  non-mmap_lock folio refs
--

commit 40f007541761a98f98ed2a5cfc8b433d98f769ce
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: Retry a long-term pin of a protected guest page on -ENOMEM

This commit retries pin_user_pages() once under mmap_write_lock(mm) in
protected_pkvm_mem_abort() when the initial call returns -ENOMEM, to avoid
failing KVM_RUN when concurrent vCPUs race on CMA or ZONE_MOVABLE folio
migration.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db73..7d59cb2f42a11 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1871,6 +1871,16 @@ static int protected_pkvm_mem_abort(const struct k=
vm_s2_fault_desc *s2fd)
>  	ret =3D pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
>  	mmap_read_unlock(mm);
> =20
> +	if (ret =3D=3D -ENOMEM) {
> +		/*
> +		 * GUP can't migrate a folio for a long-term pin while another
> +		 * vCPU is in pin_user_pages() on it, so keep the others out.
> +		 */
> +		mmap_write_lock(mm);
> +		ret =3D pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
> +		mmap_write_unlock(mm);
> +	}

[Severity: Medium]
Can holding the unkillable mmap_write_lock(mm) across this retry stall the
entire VMM process and block the OOM reaper?

pin_user_pages() does not set FOLL_UNLOCKABLE, so mmap_write_lock(mm) stays
held exclusively across fault-in, lru_add_drain_all(), and MIGRATE_SYNC
migration.  This stalls all other threads sharing current->mm, including
vCPUs faulting unrelated GPAs, and leaves queued vCPUs unkillable.

pin_user_pages() also returns -ENOMEM on genuine memory exhaustion
(VM_FAULT_OOM or failed migration target allocation).  Under OOM, running a
second direct-reclaim pass while holding mmap_write_lock(mm) prevents
oom_reap_task_mm() from acquiring mmap_read_trylock(mm) to reap the process.

A per-VM killable rw_semaphore (read-locked on the fast path, write-locked
killably on retry while keeping mmap_read_lock(mm)) would serialize vCPUs
without blocking unrelated users of current->mm or the OOM reaper.

[Severity: Medium]
Does taking mmap_write_lock(mm) still leave the migration race open against
folio reference holders that do not take current->mm->mmap_lock?

protected_pkvm_mem_abort() supports memfd-backed guest memory, where a
concurrent caller of memfd_pin_folios() (which takes no mmap_lock) or
another process mapping the same memfd can keep re-pinning the folio:

vCPU (current->mm)                 memfd_pin_folios()
mmap_write_lock(mm)
pin_user_pages(..., FOLL_LONGTERM)
  folio_isolate_lru(folio) -> ok
                                   folio_isolate_lru(folio) -> fails
                                   unpin, return -EAGAIN
                                   loop and re-pin folio
  migrate_pages(..., MIGRATE_SYNC)
    refcount mismatch -> -EAGAIN
    ... (exhausts retries)
  returns -ENOMEM                  <-- KVM_RUN fails with -EFAULT

Because migrate_pages_sync() gives up after exhausting its retry passes,
migrate_longterm_unpinnable_folios() returns -ENOMEM again and KVM fails
KVM_RUN with -EFAULT.  The same can happen with non-FOLL_LONGTERM
gup_fast() pins that do not take mmap_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209082612.2486=
47-1-fuad.tabba@linux.dev?part=3D1
