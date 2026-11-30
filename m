Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051560;
	b=SpotrS1GvSn2T2B2JbdqVb2HNivHyzoN1E24IgOImGP3DMNQCNd95wQNQ9AQdX+XEJql
	 0JK4FpQwgS/pSKgklJY3vP2+wMMAKdwGB++dpt6QkEusj17axfCHABigEx0gM943qiJR2
	 bpedraZT62xj1beJThkS4AybMnr/2Zgh/NcD1+kCkGOnmdYUPHABjBYGqPQjIHXbMndEn
	 lDND30ZDEoU9uTGfSdUkBa9WTLolKH9G18/koswciM+xQJazdCVZrnMr1vMMrt9dHUCt1
	 7+/+V3HuSlJByQlltHACkxVC7iLgJ+zFvKfSHR6g3DCIf0flm1iUYtwG/jDQBL6lpmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051560;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+V8reW+OEuWcMqeaeRPxdfch6bBVF7C4P2UEcL+gUuA=;
	b=NqMXkDy2J8D6/3Kwg5Mai80RzdCGSnTcnXjE+0tgBuHDF5HiMgl6V5D/saiRoNNgmsl6
	 SSXKQjXBD8JTfRgVDy5fySt0IPFqiHDqKSCY8HBKV61/ZcAwRW6HlN7p58UvUtjeXCfYe
	 gjhRn4+y4X3FZAUhENXQWt3U8Jv2yyaTewxONnjJ2CHemxfh6jKmIHrDAepjsATfhh1aB
	 ajPNlK9zk4zQiwfipmQ/g176K8UCYocIw63XtM/Btkvn5/9OxZ3GbYYUtV3PEgNybZkaD
	 Cpj/zCoEzwDTPHXL00TV0VXZOZrPkR9vPsMGpxoWsAK12rkHQvfGwyg3bMlf8vo2+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LkrZmWor;
	arc=none smtp.remote-ip=95.215.58.134
Received: from mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7589F606A320
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7589F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LkrZmWor
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=QGDumdZUQrKXiqatCJni0owYAx7N1Y0Gh5y19E2vxTA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796051557; v=1; x=1796656357;
 b=LkrZmWorKhhMfaI5JG5nqpf7reeMlQ8EWb8wHajrfRgVFuOs0gOyjLRRjKgOopb7ffq5ZsWD
 bxiWaWD3jPmUrhKmVUAiNY6f4gOXpFzQZCcCS/5xoZtgl3wAqOwTM9JSnLesn2ETnfNVgiUZXGN
 n6TakOhCXhfPpy9CMr4XwB1I=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id cae78324bc73dcd6;
	Mon, 30 Nov 2026 15:12:37 +0000
X-Mizu-Trace-ID: cae78324bc73dcd6
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6688e87.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:12:33 -0800 (PST)
X-Gm-Message-State: APuU4Z+y77HomtUYescSaKlWPtB5QHImBgnmSaXJtOrfRaN291AUpLY3
	FdYCbqR1mebqsEttKFryQGAwXmNGW2AAoyd4JndHLWZ2bFYwj7HsbqDK49/Rlv3Di8NsMhYOk+a
	OkYIzPyoVyMT37qdlaFaNKWzbEVJbkWg1XDjkqDAc
X-Received: by 2002:a05:6512:3502:b0:5c1:488e:a067 with SMTP id
 2adb3069b0e04-5c200ba538amr913409e87.16.1796051552216; Mon, 30 Nov 2026
 07:12:32 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
 <20261130144438.3176276-3-fuad.tabba@linux.dev> <sashiko-outbox-241445@kernel.org>
In-Reply-To: <sashiko-outbox-241445@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 15:11:56 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxh1bvJn+GVcDOMCUwFdqG8KA3et8LnD78tTM9ACKc70w@mail.gmail.com>
X-Gm-Features: Aa3M54qQ88NKoF8fTSQSuyqVmFhGFOFtBLltDFBp7gmoHoVfguwOe-3ASo6V_vY
Message-ID: <CA+EHjTxh1bvJn+GVcDOMCUwFdqG8KA3et8LnD78tTM9ACKc70w@mail.gmail.com>
Subject: Re: [PATCH 2/3] KVM: arm64: Reject KVM_RUN on a vCPU that's no longer initialized
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 14:55, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [High] KVM: arm64: stolen time underflow in kvm_update_stolen_time()
>   [1]

Known issue, Dongli Zhang's series fixes it [1].

Cheers,
/fuad

[1] https://lore.kernel.org/all/20260904175550.430266-1-dongli.zhang@oracle.com/
