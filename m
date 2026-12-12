Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070835;
	b=wIttrcgRahW82U8cgqmcRopcCpEuI0KtWYvpyvQTh+ZUQ78LQw4S+/RwnVfPGXDmNKR6
	 azdpzAuB1Q/1xyNZlFPEw3OuVUVNeeR8esEFUCEQWphmh32GjS1RpRBRoIUGwmWmhiL1a
	 p/A6Q97MpznvY2b/i+XNvjQLv06K7Ds2vIr5QSqxscv73oVwXlKLkJ78H1NsF7ilKdgBU
	 xIXTOdcY8Ae9bZAdgoKYmn5stFPjXe+Rtz5KWj5y4fdXtqnrWq1PkxzejXijF2hlgtyi3
	 NiMAhTEN6ut/b+halv8BnVF2SIYdxRoX3Q8VjSwbKI+eZPv/+cXY+UYvNPqkNz5VN7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uNhUFSwxGHtbzdfzAReJ+E4f7flBtZOCW9R2VvurFqc=;
	b=ktwbjqtqC5ujtjrlV90n+fFrxkVaAie5MQI2jpYLDLIOexFE8Az2hM6XaDqXdZKNTqKX
	 ZAO+ICQNbjxzD9hpyAtjqQkVoOEs+5LVmJNsDrZcIfRskPLvVeijLN7t+ruEnaf4kbH6z
	 ue/fhJvVM7tFphKMg2liPfCe4/dxD0MANdviX6uHgU6RD1t9IDnAErBvlJfsg/Q1V2SJR
	 zLZLlfLnu3nG7zDKNF32TCgI5m7FluS7k9Qm37WgDruuWPOHRj8RtpXykqZBnDMRoOJRh
	 s9nhbPd9393IHnFGn6DqViypvN4Hvj3Byuq1j/Srwh8r5oNQ5ppTLRWYFE4QmpGNqtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWVqSiZJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830EB606A31A
	for <kvmarm@lists.linux.dev>; Sat, 12 Dec 2026 10:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 830EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWVqSiZJ
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67da564d9f2so2328678d50.1
        for <kvmarm@lists.linux.dev>; Sat, 12 Dec 2026 02:20:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797070834; cv=none;
        d=google.com; s=arc-20260327;
        b=qOzRyDKtgfTjQsZRop50d+yXivcyqrX2WCowDO06yd7CNqPNYJMx5kwpRtqahaTagI
         vTKnvQjsoH491/ZOhLNWvLy8qsnK3Yly1Yh8JeyJRn9ZE8JxfY+C9pXZT4uLdZWfV2Of
         K4WAWDovjTycZzJv0uCuzGCPuhGryGAa5IzmPFuTAxGWphIzRcOjDBZl0q7aEag4rvzR
         YRqUELnR7Z8gVbD2od1XWSkrdB2oTd7hR+KLTHBL56+SjNpIkh+8sJrFII3x/t4cWLch
         NYTktYPATctvKkRlr+iin6SsVYf1R8/wYxNaxE9DL6zw1ahZIGDMrjRkRXWdLfUa0cIb
         R9Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=uNhUFSwxGHtbzdfzAReJ+E4f7flBtZOCW9R2VvurFqc=;
        fh=U+xE5ql2+nh9kI6la4DR5Pc14WXwPeJcN9YmAWvSYEo=;
        b=VEqFTq+1XHt5eb+vx8VjqX84s5AdcWJJKKfpR2NngWlbE/IVEwGJMotmvPRlmKgCja
         m7lfAQlvt426gVpuQV29t7r+pRS/z4dvjgCuom/K5HQl5XBqxh1OAHk7KP9BO1EJJsCG
         NPo89GzkZkKc/27U80mMJUste4fKFw9WB3FwVMscTkdkTlk9sx5aFOg1+gj6Y2cyod7n
         XOlckhE7btosSJZb/Ih59sBSV3bgema5QO19+yTsEUsPwJnLCVxUm7YvrppnxG5k1dPG
         qVvXlaR+LLakOljBVYhkHa1l9N6Xi95WtDQt8Hs8tN4yx9mK7hGK9ZQYbblWs29N2XAb
         9gEQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070834; x=1797675634; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uNhUFSwxGHtbzdfzAReJ+E4f7flBtZOCW9R2VvurFqc=;
        b=YWVqSiZJcgzS2Sv1mPOlWWbEY0hTnoIKnYVpFsiY7yb+VyPx4HyreNmCxa9UxT+LuC
         Qh7u/EMJESbcpwABR5oib3kEggpKQQt2oFhjXsTYjNhRIzmCAE8H5MfjanZzZMzWmhw9
         D3U2zRgIFF9xc2+of6Jw9aIt88+9B8zOyYEH6UbOBPAIX4vKOd9+erTlmyr1DPK5sL0U
         at3Wqo1voznRKUZmW6fWcepKIAFCXI6rk7LOx2vrsVCDjIe63hHM2jnj+DaEWrXuEzQ7
         EkPy+9c6m/JmrgvOcvFNd2YvdsUymgdi/v/zq2xNpYhhoD0U88zMwlr3fQUrmIU6s9v0
         fOxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070834; x=1797675634;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNhUFSwxGHtbzdfzAReJ+E4f7flBtZOCW9R2VvurFqc=;
        b=ypsW8xyanEqisZ6ofxJ6yzdUgjL3CV+AhlfeLZ7IZdQ0yc/eUipBvMuWfviO40Gsyu
         kTJBE30rzjRor5hTfKQkLv/Y6I7a+qq8o6m4TXJmzAwlrntkPvt/k4I5seygl3aBOEMR
         b4Q8x8Xfg3DtBiLinZ18ARA44ieyANDomaR2geICEwzgvMW8dpxWsp8khyrrmDgvbVsm
         CCoz0H+u0jjgvaVg6fX5FCjg0bps9pUtXV2l9wrZpEgdmZWCbZR1koAysIp9ASgbnqQ8
         4CaPim2znQ3xwbcukaoh6p8gYwJuOBSvMuYbEHYBXGHKQSZyzuUgKBFFKlKwJ+i0XPO7
         d58w==
X-Gm-Message-State: AB4q+uHfoiuaaEsrzWsHqeRpKvckJOGpOBHaqn8s+Ok7Z+pGjb7jndEz
	fFkqRDPv+scul2aR08zW7RZRnLRS/aTpwz8oVJkd1//hlIPJqvkswOgsqDepFl4sE0a9NwMmKXC
	rntnKnqanU3ILfJLFO49VFlcbbcZ3Gms=
X-Gm-Gg: AZFdTZfLCuUW+2uWOZ8FtoiEjRIu3XIWmc/PI9O/efKvobJRUXonE5qpyPjBCqHdYtG
	aqTNnzYvLDTUrx3IY74EheUgkan58tS3uFcr+PTeeZ8GpvarRd2VTYWqtOc8seth95MvJgVQKDk
	pBwHNuGnezZJynCLVcxvaM89R3rdCpgTveYZttpz/0mb/p56hF5in9mXkVE/7Wgm/siX6+5vhPd
	di2oGO2JNkpc1SP13ANnZyV0Y76vUMefUHNPysAVp1Yc6Qr2PuAadHhcFidzIfdhFA/7mPRxiOf
	W1kCGvQ2ft55Vx3XtxTzMF21VPa2kTxn6F3yk2nriL2eJo2PiFCc8wiliSYe1yjtRsZoPkbSZNg
	4iiY33LpH9jbM+8qjLNWCM+YTa6+JyxEsHL9OTCdyKWN2Vsusqm8EFumYDyZc8NhyT9zbC+zaTe
	V+SkWaGpu+KlOcI3akDwHoJfxlSys29Hb19dy8ubI4BYEumo+OBxHM1X3ybUKUwT7jBpmIb5Wev
	IPAC/h6BEb5dw==
X-Received: by 2002:a05:690e:c8a:b0:67d:b34c:9f08 with SMTP id
 956f58d0204a3-68067e20aecmr128930d50.50.1797070834360; Sat, 12 Dec 2026
 02:20:34 -0800 (PST)
Received: from 797543243927 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 05:20:32 -0500
From: EJ Campbell <ej.campbell@gmail.com>
In-Reply-To: <20260624202446.1698535-3-oupton@kernel.org>
References: <20260624202446.1698535-1-oupton@kernel.org> <20260624202446.1698535-3-oupton@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:20:32 -0500
X-Gm-Features: Aa3M54oNHuVMl4oG9ES2L0JBq6wK_FHz4Zn8KLErGFgNnCpj3GLoS_n6jnNHKgY
Message-ID: <CABXAF10XSX=havKK2kBMz8Yy3BeB+7+WmrJC2CyvvEb13G36mQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] KVM: arm64: nv: Treat S1PTW permission faults specially
To: Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev, Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Wei-Lin Chang <weilin.chang@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Jun 24, 2026 at 01:24:46PM -0700, Oliver Upton wrote:
> Permission faults reported as instruction aborts with S1PTW set are due
> to missing read/write permissions for the table walk, not execute
> permissions on the output of translation.

We hit this in practice, as a livelock of an L2 guest, and this patch
fixes it for us.

Setup: Graviton3 (m7g.metal and c7g.metal) hosts on v7.3.6, NV2. L1 is
a Firecracker guest with a virtual EL2, running v7.3.8 with KVM. L2 is
a Firecracker guest restored from a snapshot inside L1.

Without the patch, L1's vCPU threads take about 950k exits per second
with ESR_EL2 0x8200008f (IABT from a lower EL, level 3 permission
fault, S1PTW), spread over five or six L1 IPAs that stay the same for
the life of L2. The faulting PCs are L2 user space (systemd, udevd and
other idle daemons' text). Over 3 s:

  kvm_pgtable_stage2_relax_perms()   1.65M calls on those IPAs,
                                     prot R|PX|UX, all returning 0
  kvm_pgtable_stage2_map()           4.7k calls
  instruction aborts injected to L1  0

so the fault is handled entirely in L0: kvm_s2_handle_perm_fault()
finds L1's stage-2 entry executable and does not forward it, the
shadow entry is relaxed to L1's R|X (no W), and the walk faults again.
L1 never sees the fault and never makes the page writable. The guest
stays up, but a podman pull in L2 took 128 s and then stalled for more
than 300 s.

With this patch on v7.3.6 (without 1/2; on 7.3 kvm_is_write_fault()
already treats an S1PTW permission fault as a write), on one c7g.metal
host, same build apart from the patch, booted first without and then
with it:

                         without          with (two runs)
  0x8200008f exits       ~8M per 9 s      0
                         idle period
  192 MiB read in L2     3.8-4.6 s        0.81-0.95 s
  podman pull (nginx)    144 s, then      3.3-5.2 s
                         stalled >300 s

The same L2 run with a different virtio-blk configuration in L1's VMM
(VIRTIO_BLK_F_TOPOLOGY offered) takes none of these exits with or
without the patch, and reads and pulls in the same times as the
patched run above.

Written with Claude's assistance; I have reviewed it and can explain it.

Tested-by: EJ Campbell <ej.campbell@gmail.com>
