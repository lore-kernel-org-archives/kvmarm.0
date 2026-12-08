Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721223;
	b=eIfjiv3fjGHslJsJ83nMV+gODLVapszfcsH2Z4aZuOBOtEaJkhRlO2XxJghCK3tu7LDa
	 8BbWFE5pW1gRdPPd3B42k0TXWpU76rBOoaI2wo0dfDh439caTmAOvRwhZhSHH/2Vi2IOT
	 BuUI+9bjxnxe6XSy0Kxnfd68hTuaTeyb0MrRVDaWnIhJxa1+Xx14uHxWbs9XiZsY7H0uQ
	 Mkif1aqYUMPnPjTvmwWxQkYgMCgYHtfsKc34myzMrS/7f5rRtOH7RFrfsrUkYYKdNH/DO
	 APX1XSaOeYzF6qGyxSCyD6Lsbfo4Z2/fqFdYJjuomX+qGY7bjgbejALHAR/+SmQI+jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721223;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IN9NGBXwYkFUcVuuN7ofBLDue9Rf3kvKZTM6CJDAE90=;
	b=HeQddJsLXm02QvP2zhwUXnSJ0d5DHPEHmlguVle0Hsl0OGpGqdJrabklud6gZVNX9cU6
	 Zb6w5mTUbmd4khvsgM0Iaiq0Y94AvqxtsZLh+JNE2anb0hIhR96mRqSWr62YLDT7ZKl72
	 84bugFJjy/JLF1Z1aBCV2ECkyTI45AxnfmvpyFBYf67lYUQwOdQSPv/surejo3Z5/uYPu
	 uIRwlnaZz+FR0Z/CmVUpejOeAt7PHdInKBD/1G0v1fky3y1lxHH+AdNHWT3OSZFaSj1my
	 hpNsE+bGoBHUxUcEU+6Cg674+hEJqvY6/E3ln6dr5DJgA4Kvn6/ltlZ2r/BhMu0tC3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eVJffH3E;
	arc=none smtp.remote-ip=95.215.58.54
Received: from mta1.migadu.com (out-54.mta1.migadu.com [95.215.58.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A6D606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 09:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eVJffH3E
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=IN9NGBXwYkFUcVuuN7ofBLDue9Rf3kvKZTM6CJDAE90=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721221; v=1; x=1797326021;
 b=eVJffH3Eur/djTeGDC9JVassDBvFoVADfbPEuMgOtoDWDXfbnSRerL6pcK1K+6RqZRLOSvQw
 uaje/uBFxQuXD1+kViEiBf4fs87/XQ3DD8tTj6F4lalI1PT9GgHBuE0vrAtlA8yNmwqrbC32qCh
 7ixffgM6wiosloUxDpv0En9k=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1d9e23e69c92903f;
	Tue, 08 Dec 2026 09:13:40 +0000
X-Mizu-Trace-ID: 1d9e23e69c92903f
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4217e87.1
        for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 01:13:36 -0800 (PST)
X-Gm-Message-State: AB4q+uHkCAxLgb67jWQdIFSOwvxNv3WqlHE3EI6XTQBlRgHDs0fAqokA
	TOPqcKKnG0RL+zWYLKI/vZZxl9zS0UsbUvJiTChx5v5c4pLHimLp9aqUpqw5tsB/BjqaSgRQYFu
	1k8MljJozS1xybNCEwxdBdke4LdjreqYlS8xdpwLf
X-Received: by 2002:a05:6512:684:b0:5c3:a01c:2da6 with SMTP id
 2adb3069b0e04-5c3ab6bb48amr46452e87.22.1796721215659; Tue, 08 Dec 2026
 01:13:35 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
 <20261208084618.2006915-4-fuad.tabba@linux.dev> <sashiko-outbox-256033@kernel.org>
In-Reply-To: <sashiko-outbox-256033@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 8 Dec 2026 09:12:59 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwrYbbq2W69kztPZsy6vwHZkt-KhTcD33OXnNPt2bWasg@mail.gmail.com>
X-Gm-Features: Aa3M54o5gdge-ka8ukM_T67eoHYWJvkXNHZa7ikuAZsHy2pFV-4-L3A__3w_REE
Message-ID: <CA+EHjTwrYbbq2W69kztPZsy6vwHZkt-KhTcD33OXnNPt2bWasg@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] KVM: arm64: Update the host's copy of a protected
 vCPU's mode on every exit
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 09:03, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: missing Fixes trailer for commit 872383bd12e1

This patch doesn't fix anything, it's there for the next patch, which
isn't a fix either but a behaviour change: the host kills a guest that
enters AArch32 when it isn't allowed, instead of failing every
KVM_RUN.

/fuad
