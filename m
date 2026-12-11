Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014718;
	b=Lct92WMtdJy3qznl8976hqrzUrtWPL8/P55kBbych/HoAOMPwXV+OC2UJZba1vPR/QNv
	 iWd77SpNp9ApTpolJXKl1hkq3I6Lp0Dv+46n275YtsipdpBUJHisXUTwW/3hmkNG4gge/
	 vGsxJuyqz+JR80gDhG9AfGqDqc3zOLLTOFnmrFYqswFTcctLOg3zVaiZir3WTlekPx/dM
	 k9Z2dcASTk7x4HJueYc6cvFK7qeZjKEdN1TlSsk9+Aog1nvjA3djsn+uczXT4wQdawCzg
	 0DOC2bKF1tyyri8J5TdUHqJSO9Td0qj9uH2EOFY4Zq12459NsBbIGYPJUvFEzkGl73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NVXjikqkGj0spNBYU1UHP5JPnwLQ7ytDuxm252SdZBM=;
	b=5ffxvxNEwJTJ5nOIjHmenO4hZD+jMGyoxKviuLWHhKqlbtOTIXfPr2UywL1O2JvD+lYh
	 hOSEZA6UT5VoVK/IwZe/5DpQg+8OgzIC228MoAOzIhnIHNz/isLcn9+bvVcaxw7ov/kBD
	 8rzQzAdPhJoRGY7tmRytOsawzeK75eRzojN6np2jxvLMth5Y0qaUfOZ5xViS9UMeRT8is
	 CR6DIC+ouLOGjIi+AtGTb50P8jdjbUPRtol9sfwyQA62jxofQHlIo6RoHA5HQglf7tIsB
	 0DOGVUMaMLjw820LVoJ1j5b0WJcjGy2zjkDNw9Q9TfvUbObT+OLujZ9XLyCl5ZzDlAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaRsnKlf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE13606A325;
	Fri, 11 Dec 2026 18:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaRsnKlf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9A81F01562;
	Fri, 11 Dec 2026 18:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014718;
	bh=NVXjikqkGj0spNBYU1UHP5JPnwLQ7ytDuxm252SdZBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QaRsnKlf2zO2SnPLB/PmXJo99bS5Qc4dhju2FYfnM25S328BUOH6+FmyntSO+Lhzr
	 FYONitT2X1ScPEg0zxzGIJE92trPPTFLCsK4+AMUlfWkX1D/iDvp5+pIcLaOX/ywkB
	 H7TbCHszMd2wQIg/bq4GUKeKj2fnZXIC5aGsZd64wPjRvu3e/sXBv16Lidd9m4b1Fv
	 2JduvrYdOX/4W9+ZvEEpBe+I51tpHIMj4MqBecXgn73sfgzfh4C9ONI3Wno8pYyXh6
	 255rhVC3o8gxW7s/zMbN1J22+9I7pElhnnkln5nadUtYITJZn7TUdl2qSt9oFTVxqP
	 M8vnUpSktofLA==
Message-ID: <sashiko-outbox-264312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 18/31] perf/core: Prioritize kernel-owned pinned
 events when scheduling groups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-19-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-19-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:45:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/core: data race on attr bitfield in
  is_pinned_kernel_event()
--

commit 9888178ae3f59d423c7037c837740fd9345224a4
Author: Colton Lewis <coltonlewis@google.com>

perf/core: Prioritize kernel-owned pinned events when scheduling groups

This commit orders per-CPU pinned kernel-owned events ahead of userspace
pinned events in perf_event_groups_cmp() and perf_less_group_idx().

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index c8d78cc64e697..ea4a8878221b0 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -237,11 +237,18 @@ class_perf_ctx_lock_constructor(struct perf_cpu_con=
text *cpuctx,
> =20
>  #define TASK_TOMBSTONE ((void *)-1L)
> =20
> -static bool is_kernel_event(struct perf_event *event)
> +static bool is_kernel_event(const struct perf_event *event)
>  {
>  	return READ_ONCE(event->owner) =3D=3D TASK_TOMBSTONE;
>  }
> =20
> +static bool is_pinned_kernel_event(const struct perf_event *event)
> +{
> +	return event->attr.pinned &&
> +	       !(event->attach_state & PERF_ATTACH_TASK) &&
> +	       is_kernel_event(event);
> +}

[Severity: Low]
Can reading event->attr.pinned here cause a data race with
hw_breakpoint_copy_attr()?

In struct perf_event_attr, disabled and pinned share the same byte in the
bitfield.  When a task has both cpu=3D-1 and cpu=3DX breakpoints in the same
group tree, visit_groups_merge() calls perf_less_group_idx() on disabled
breakpoints under ctx->lock before merge_sched_in() skips them:

CPU0                                    CPU1
_perf_ioctl(PERF_EVENT_IOC_MODIFY_ATTRIBUTES)
  mutex_lock(&ctx->mutex)
  perf_event_modify_breakpoint()
    _perf_event_disable(bp)
    modify_user_hw_breakpoint_check()
                                        ctx_sched_in()
                                          raw_spin_lock(&ctx->lock)
                                          visit_groups_merge()
                                            perf_less_group_idx()
      hw_breakpoint_copy_attr()               is_pinned_kernel_event()
        to->disabled =3D ...                      ... event->attr.pinned
                                                <-- data race

Because _perf_event_disable() releases ctx->lock while leaving the event in
the group tree, hw_breakpoint_copy_attr() mutates the shared byte under
ctx->mutex while is_pinned_kernel_event() reads it under ctx->lock, which
triggers a KCSAN data race report.

Checking is_kernel_event(event) and !(event->attach_state & PERF_ATTACH_TAS=
K)
before event->attr.pinned would avoid touching event->attr on user-owned and
per-task breakpoints.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D18
