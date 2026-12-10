Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945998;
	b=gcGXhRQz86j7aj6Wl5OU7CuLCT2JNVRCFZ7sViiVXFTlqB2iezOE6bUpGEnN3bO73Ztf
	 ZdvCECImGA57ApQvD8U/EeiHZsUZICy4r94XuV5ta/dWnWj5Tb5Dh8PiCoq1/nwPX9P5X
	 7AbA+gKJ9VjUpZYIzbpgvwXoxfvF3rOEQVzhX9yAoGnlGCBmfILAiUazI7d6cO4sZBFH7
	 iZlxNSVdNdyItmY24dFT5U1snu0413508PQYmKqbOJ0gwvtLothzoxQEFIKcyGDcPa9R0
	 9Fj9+GeHo+Qeyfg1/uAJdz2S5AWhdvPb3B7Qh2vZEWtU0zavRId6+NZJsyWFdDSR4NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945998;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	b=4oEGjrBzZEF7LZgNKJhyqFaLnQ9u8doxNS1/07r6SKdFPpASSEMCoV5pCqZGA2pS2uJP
	 5hsPi7JWFN2x6dLvXjkVq1qVxC8sWW9BgzOGyVZWU7mg3lkq7wZ10OMSUb/VBOkA+F9hn
	 vNvM8Rh6s1MnF6fYRB8BJoq4xiCZAGP57sZo1yjMrqu4/tlRy8U3LofQy/NCkiYeoDmV4
	 anFgVj6Mosb1XXpRunKiinjTcscriisWlDGEDS5H3xjCc+38H8Qrh+7MKOZSuBLCbLK/4
	 bSzgmrFqRdV4FPNF/DbpywqQZhqJVUDU4Mh++0WZu6GgwBCtux+BK4WSYUbpdRWxBsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7550606A31D
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 23:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56C61F00A1C
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 23:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945998;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FFj2gR7XtI7uJPefHuopYB/2PRMMHSmSaDx6x7KUl+ELEvwNWY/+r60kbyfAyTRbD
	 O9H2zJBG+4BsmdFk2bb3BpCVWRlZWnVvF/44oEaK174hpf9RAcFi1tiAYghY4mNkFQ
	 l0I3pCSIbIma302hDqS9qfttP4qrIedz19ytnoWfzwYhkADJMWnulADgSpCMFlkVSz
	 0s5R93/tMrryOb3YBuql5JyUbW1AjLFjJmTLUjtjPhmiJNInG6m7rWVhhicXSojPEg
	 JkI9Letnv3yJIdx3uMyI3cFlPdU1jXXRJTrBgEIcHt+26htQ5KLo4Cofq+TKC4jdxw
	 kejIKBPkgsJ8Q==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so1308191fa.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 15:39:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5Otq7t2/9a3mJwcnA4ta9C9rTR17ZbQCI5G5NKxY70vAGU7ya3Q8EUm3dtIK0CSDOSQfKOqU=@lists.linux.dev
X-Gm-Message-State: AB4q+uEsW+Ev/+bSDt033Xxe+P+yXo+De8+TUfOdYqnWVw+ew64di2EZ
	4+flI0QOvN8Pa/F2x3AIImmknnnN/0hQ01cQuXvoWOOO6RRxuAAzl70LAQc2h6LMdxoc2xZyABW
	iXmqYwHqJJJdWwMQStO6tZwhVxYO2Gdw=
X-Received: by 2002:a05:6512:3b10:b0:5c1:4ede:6fcb with SMTP id
 2adb3069b0e04-5c50739eeabmr33414e87.8.1796945997265; Thu, 10 Dec 2026
 15:39:57 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261015142552.4128028-1-ryan.roberts@arm.com>
 <20261015142552.4128028-10-ryan.roberts@arm.com> <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
In-Reply-To: <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:39:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
X-Gm-Features: Aa3M54rsBAhZzji6oE0mr7LwxAtlLUiatNS9rPyMPmQ_GR14ZOs1Z6JbAoOwfBQ
Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 09/15] misc/arm-cla: Add userspace interface
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@nvidia.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	morten.rasmussen@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

following up on this because I thought about it some and
have something to add.

On Tue, Nov 24, 2026 at 10:40=E2=80=AFPM Linus Walleij <linusw@kernel.org> =
wrote:

> As you mention that this absolutely will not work unless the process
> (task) is tied to the current CPU, this should be verified and enforced.
>
> Obviously the task is running on the CPU it is running on when it
> gets here. What we need to ascertain is that it absolutely cannot migrate=
.
>
> Essentially it needs to execute as a userspace version of a
> CPU-local workqueue or other CPU-bound kernel daemon
> that uses kthread_bind().
>
> You *can* of course pin a process/task to a CPU with
> sched_setaffinity() in userspace and at a minimum this
> chardev should not be allowed to be opened unless the
> process has already done this and the affinity is set to the
> current CPU and the current CPU only.
>
> You want this to be enforced, but userspace does not provide
> a way to irrevocably bind a task to a certain CPU. Interestingly
> the kernel does, PF_NO_SETAFFINITY which is used in
> kthread.c. The only thing (I think) that can affect a task with
> PF_NO_SETAFFINITY is CPU hotplug.
>
> So I suggest that you might want to pursue some syscall
> extention to sched_setaffinity() such that PF_NO_SETAFFINITY
> is set on the process inside the kernel after creation, and then
> cla_file_open() should verify that the affinity is set to the
> current CPU only, and that PF_NO_SETAFFINITY is set.

I realized I have another instance of a similar problem on my
desk: it is apparently perfectly legal to have Cortex-A7 SMP
systems where only one CPU supports hwfpe. The Broadcom
BCM6846 has this.

Now that is a low-end ARM32 system, but it has the same
very issue: if you start an APP using hwfpe on CPU0 it
absolutely must not be migrated to CPU1.

In this case that should be hammered down by the ELF loader
perhaps. But it requires the same very strict pinning mechanism
as you need for your patch series.

Since there exist hardware-dictated usecases that need
"very strict pinning" of tasks, this is something that the kernel
should support and we need to talk to the scheduler people
about this.

Yours,
Linus Walleij
