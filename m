Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074470;
	b=FNoR6C+2bVqWLqogAP6pNaesQuWRwAbsrFVK5x4ohNVY7+cAnGW2xv9lBp/9kjMHEBDP
	 c1Z8czg0CrZb8lJO0K6qzl1ZYLGUOPx3PJHacxoJkdebjwdya4no2ED5OvqH4ZN5tziYZ
	 Or8QS5kxdCmEpVgZ3HbV/qWC/izSCfhi/2JVqypAB3nIS3NYC1URbGO+XjTNgW9E5n1/1
	 EvyKALzOm3nEW3JecgYUXsW9IYOVKIHhKiXOU4li7+y7dafqx4ez4z4Mi+Xnm+gDCQLF9
	 JuNbnQmmlkRHoSIv/Bz4LaIAUQpwA2x8mmxlfQFH2hFaEylLckZ57y1j+lGcFGWNG5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074470;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pZ9vNw+0dfEEvYa+zGNy7zcLly0fqvBq6arPZNRoaio=;
	b=dQKP6iShIS3dQjdPeS/O5LUalkkI6fEDRntvWxk65UhMFhVRQ5f7J8Etjfs/CNLbBoDW
	 2hnG3gMk/lDmCbMOw29GVNTwHlYNAyzSnL1BwwMbuMStRAA19yqrK1qIVsIsr5h7V4ZnV
	 JoY/Jgv4mmMA2qSxptA3wo+JG1/X0gPsa8fugzgsxlqDk3K5DrCcUuGR55lkjD7zwBG6L
	 Gxu00q5Hal1x3QaRCfbmdmgba4sQLs5s99uMB6EvehHXf2YFNQ8C29b59uxLryLI9rnBC
	 CogYLn3vVMEjMdgMS6Cx7ES8C7qAsUkirl/Ipy/ZWSPRo45WJTTbcykDCqnQEzT84qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNN1M5Za;
	arc=none smtp.remote-ip=91.218.175.158
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2584606A31A
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 21:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2584606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNN1M5Za
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=pZ9vNw+0dfEEvYa+zGNy7zcLly0fqvBq6arPZNRoaio=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796074468; v=1; x=1796679268;
 b=GNN1M5ZaWH4IJZA0v8kD+ZujX0A7FAfNamNIptM+KuIWMO+5F7psAG9PBHYc1WUx0tsUa+tu
 Y/Mawzf6qAP1/YBvabgax5SQs6hwvvYaq3J19Ur8wBJ+hJYwqpHEN2Q8MOMxfqVLB9wFe72kVgi
 yn63AL2N+L8ADjEx2Q5jIW8g=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 590c4b45da786f9b;
	Mon, 30 Nov 2026 21:34:28 +0000
X-Mizu-Trace-ID: 590c4b45da786f9b
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso63444e87.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 13:34:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWN3TQTzkLcu6feknLNbVGPRb9kr7mUH+QrPKpR2Fi1eVG22KJ31h91p6uGBjg8vns7Dg865I=@lists.linux.dev
X-Gm-Message-State: APuU4Z/QjeQjeYM53MdTqVv3/nOOzxMjS/uX67OYewZJ5iOnkFi/yr1b
	t+Ciii5+/NNFNg2RB0XyOILrb3kmVdeVgCtuSpvDJ2Yk6TbX2VrHDrQJFcZuHrTIiuDRGr8YKnj
	9E0psEdF/F38aMOG/FyZTr3CI0UHpzpwyzL/VY2HX
X-Received: by 2002:a05:6512:b08:b0:5c1:26d6:ef64 with SMTP id
 2adb3069b0e04-5c1fbb63d55mr1136463e87.13.1796074466848; Mon, 30 Nov 2026
 13:34:26 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 21:33:50 +0000
X-Gmail-Original-Message-ID: <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>
X-Gm-Features: Aa3M54q0UV2rWgIAzW6NJ_juxAmLt9wlh5XU_TYF6xDtyE2V7vKWe0PpqxxAbNc
Message-ID: <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>
Subject: Re: [PATCH v5 00/25] Huge mapping support for protected VMs
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Mon, 30 Nov 2026 15:56:44 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
> Currently, pKVM handles stage-2 mappings and ownership tracking strictly
> at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
> block mappings, thereby enabling Transparent Huge Pages (THP) for
> protected guests. hugetlbfs is currently unsupported as it does not
> appear as swapbacked.

Tested on QEMU with CONFIG_NVHE_EL2_DEBUG, protected and non-protected
guests, including a THP-backed protected guest that gets PMD mappings,
which are split on share.

For the series:
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

With the patch 1 change, for patches 1-24 (until we figure out the
Sashiko finding):
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
