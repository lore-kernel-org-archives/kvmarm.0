Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897469;
	b=pwbdLDxZLHn4ZLwHDZYCdnQHkNq/MBMrHtDl5lN7u9Yl7aSMMprlEa1SFFEbEdIkygjn
	 DKlA/z4lZCWmL64nGaV/pEICP1pTnUgCh6JJMltY3EH9yAGf3zl3hHrTYPsjxAiGr2jgz
	 kDFtAO+51htrfBpOvIkPbAfgx8DMkcib96oYrsm4uPPTIBRPozOCp/IDOxqHdUksjdr1x
	 inKC644PjaR8uQ+XwbiLcLiOcpEWqoTKYU8pxh7OwM6Fpxa2v+NSz3GRNsBFyIZjWbx01
	 gRdwe5frL71ajfUejyK1Ae0UOucD7h5LsZkvHuX7px9oFyHZEMSYWO23xXC0zSJB7nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897469;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DGsIPaTG2oEmwBJsmL2KijagcDoNlYXpjCZu+iWSa4s=;
	b=lybT6mEP2qXteIR9BkfbxNkLjwhPPjnM7hP39jVm9Q/Vk+gtFG9Vigs65GsYUA2Jy9QW
	 8Lz01zYtK/a1h+qX2Ql8Mfy0PGRkNEKct/HJ4hUM3ZktkJnO27BnrdG8IofS0wUbS8MTy
	 BO2Y8QBOCeKyRaxkW2S+ypEl8xQ8V6w+Gg+aQ9zI5tc5eosebyqMpVqgh6Cf0cs2Xg6ZW
	 ZPPY56UArW9jrTBcAoKAIXillyf0u3wBbvvdwk7fOdVRqNyse+0n414eoKvypaLJzumt6
	 39fDFYySrEcdAtIVg0fzHcSGlz/z3Pkl6o10E864A+QwlX8V/9Ix24pbjeX5Ybrpb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUkAYMLp;
	arc=none smtp.remote-ip=95.215.58.59
Received: from mta1.migadu.com (out-59.mta1.migadu.com [95.215.58.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673DC606A69F
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 10:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673DC606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUkAYMLp
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=DGsIPaTG2oEmwBJsmL2KijagcDoNlYXpjCZu+iWSa4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796897466; v=1; x=1797502266;
 b=vUkAYMLpyZSL4Lqwg3PTH4RbnFJVIFLhAE9Cqofxb+hFFswD7udIqCcLPxzJFpYtV33p0R7v
 vUeaSafaV/QLpwptWpz6+DfTtJy6OHnt4dDwDlgFmS3dG1D/ybfxv1zVFmwtUlwxmiRXnci6VGt
 +8Wa65s5z2kZy51Y2wHjyCrQ=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 63867a890c6bc4bf;
	Thu, 10 Dec 2026 10:11:06 +0000
X-Mizu-Trace-ID: 63867a890c6bc4bf
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9055e87.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 02:11:06 -0800 (PST)
X-Gm-Message-State: AB4q+uETVH0EVE2eo3zcxjxH+b885Qx1Ig3znat2F3v6/0j4JQK1KAWv
	srB9T2mYuXkGvVsnzOv7jcSd5cqr/0cymBKJBsltwCvyaH72DOcAyKtuMFRYhSDI28bKf258Y90
	lo+omT5RY+/HbroGyOGlr6BvCW0y5MbCxUZwHz/p0
X-Received: by 2002:a05:6512:128a:b0:5c3:9c32:f5b0 with SMTP id
 2adb3069b0e04-5c45af5d6demr88671e87.0.1796897465151; Thu, 10 Dec 2026
 02:11:05 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-7-fuad.tabba@linux.dev> <sashiko-outbox-260586@kernel.org>
In-Reply-To: <sashiko-outbox-260586@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:10:28 +0000
X-Gmail-Original-Message-ID: <CA+EHjTznXcYt5r3-68N1+waOhoOWXGyxuMAf-0doF+AKAUAcSw@mail.gmail.com>
X-Gm-Features: Aa3M54oD5hwNvtA5bb04uQCafe44pVxDFYfyUSSWxKGYt3tcPfuYMN-Oor_yKzg
Message-ID: <CA+EHjTznXcYt5r3-68N1+waOhoOWXGyxuMAf-0doF+AKAUAcSw@mail.gmail.com>
Subject: Re: [PATCH v3 06/18] KVM: arm64: selftests: Add protected-VM library helpers
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:55, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Can GUEST_ASSERT_EQ() report a failure here before the ucall pool is
> shared?

No, the host faults when it reads the ucall instead. The test fails either way.

[...]
> [Severity: Medium]
> Does pkvm_idmap_gpa() exceed the guest VA space when vm->pa_bits is
> larger than vm->va_bits?

Right, where the default mode is P52V48 (a 52-bit IPA and no 4K granule).

Cheers,
/fuad
