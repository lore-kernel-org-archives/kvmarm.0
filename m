Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326084;
	b=UA2AjB6psch9csmIIbUXn6SUYxBx8Aoge88kDuQ2dUgYAO9qRVSQQku0VSjCtHKElGm3
	 YITLvHXWB6EUbjfHNcpJkG6Jekp6v2Brr2iieW+e2qIy2DKp502HMPPR8DQ6zJAt8PWmE
	 kjWAPw4n/NBPX3+bDjgnvWCsaoDuZFUF5iRI0xrc0FYouPyN4Q3zovPqknBci3hXPbTtZ
	 E/eJiZtXt//I4bmlRyt5DIMUGnVQDpp3qHexVkGC20K04yYyC49RxDgERqBZmMD671BHY
	 TG6BT38jbkBydpQuZC/9Mbo7fOHstIEPMVWcYE2R4laAuTP6UE7C/C9WkXKV5Kcbz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326084;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=OVwn5p3Lj7z0cZizkRCI4ywZcNLrOuWNdQd6yykwmMU=;
	b=ek6R/1tcP5HJrMVD6pqB9I/uNNwhzvoSISz/OqLy9KtLdKb4pdl+l914wAhTF98eXyqu
	 bISI4U1Y1i02/k1Ml3siF+DMq57cvsvhI7T4kBrXH2IWEdwKWRUOmshE7iWzq4WcRIqLk
	 fyYEGb37XCFGlTKtLeeODgcUv4LqNvFb3edKXATYh64pnxbB9YdT8gMgTSSrRaUmNqzMs
	 +affSqSEqu2rdPH6QCCa+3Z1gpt0CzbM97T3Ep5hBq951tJ6PV0Y4IZ87Q6+8Tk097WuN
	 ItuAWfD/fHxORsoXvhd7WXKo3H70jSnnEgl9RoD2sI637NcmX7n6fE+byNLNq4KxMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qoi1X37F;
	arc=none smtp.remote-ip=95.215.58.231
Received: from mta1.migadu.com (out-231.mta1.migadu.com [95.215.58.231])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140F6606A68C
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 19:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140F6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qoi1X37F
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=OVwn5p3Lj7z0cZizkRCI4ywZcNLrOuWNdQd6yykwmMU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796326080; v=1; x=1796930880;
 b=qoi1X37F4XDRfe7GGRd7FRlzXOW7K0SIWiMEmXq8kXCP8JBwswILaBdnd4t3W7D22+T/r6kK
 GzpO/TooYdLu87WEJ0mIc4Thk9Lb2YbvSkqVHhzu2FS7TFhT+DYenLmRgKrYOE1ZAfVjwts0qNG
 GImgobEW6gnWtI45UVAIwPpY=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 188094b3374428ea;
	Thu, 03 Dec 2026 19:28:00 +0000
X-Mizu-Trace-ID: 188094b3374428ea
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so793e87.1
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 11:27:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQgtB5X3AZ1A6m5rHZ0QqU4JexzuahEnEVYoJ4afvNT7Z6xEI/XtFWRQkVMuHx0et/mOju/Xo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+7tH3yDFNxr0kpdbG3YlzS/zh3+ULvEoBmHaK1nXuiYD1FnXAc
	g5UQ7JHT5/DMOm+54yBFRbePkoj4m4Eev3PuiNesO7vNl9/lHBONYDSp82f0xD34ote7wVrsoX8
	+i18N8Ibp+Fxy0j2NQEk9joaOIdn8cub0d9mOu34S
X-Received: by 2002:a05:6512:124c:b0:5c1:5bc5:f373 with SMTP id
 2adb3069b0e04-5c384af5658mr8090e87.15.1796326078877; Thu, 03 Dec 2026
 11:27:58 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 3 Dec 2026 19:27:22 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwrWLOXOxhvKT7TKggLc226O6XgEsU3ykSerOjGLg=oOg@mail.gmail.com>
X-Gm-Features: Aa3M54ryV3hSNnbVi-usDc1zF4xmZHyh-OwmhTOdFmTjXkOs9Fcc9InA7FXD7L0
Message-ID: <CA+EHjTwrWLOXOxhvKT7TKggLc226O6XgEsU3ykSerOjGLg=oOg@mail.gmail.com>
Subject: Re: [PATCH v6 00/24] Huge mapping support for protected VMs
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Thu, 03 Dec 2026 11:51:45 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
> Currently, pKVM handles stage-2 mappings and ownership tracking strictly
> at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
> block mappings, thereby enabling Transparent Huge Pages (THP) for
> protected guests. hugetlbfs is currently unsupported as it does not
> appear as swapbacked.

Tested on QEMU with CONFIG_NVHE_EL2_DEBUG, protected and non-protected
guests, including a THP-backed protected guest that gets PMD mappings,
and one with a low RLIMIT_MEMLOCK that falls back to PAGE_SIZE.

For the series:
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
