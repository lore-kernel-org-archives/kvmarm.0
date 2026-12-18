Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594550;
	b=Ag7UNfbCqGNK89aidCVnNa7hxokiO2cxX1e4Kw31zx74yI2LUW5DNXx5HqhnPzjxvrJK
	 q4TWUTLe5XYb/DHhMc48gQBYRNcy1U6Fuxssg/dSdMBNVY6bN5cFSECI8zffLhhtj5Hmq
	 hhQCe6A3dn0XvWTcNz4SCLelX1GT5dtrGy9pVTo8S4z2w4mImEN2F8j8FV76qzc7ToArh
	 FpgxwhL0JNv9RxWiouEUVZoLZc/1yC7ekAriC57b6pbV++v7wrq3G/4h/ITQqxQfk+BNI
	 MfCWxVdxmLowQhfxjb8vFpel0pNMOREm3zGq5BWLMWOJepnTAv6A0UQhtA7nwxRAazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
	b=ZYTxt6kSRGuzfD5DiH/qZChFEC49wGvwTwJSwkXzbPottKNkHQMk8sQ5eLsAVo8hJFGx
	 SjsQkDXqpSpeID78YskrUjnfVoLb68gaWAzWZS/Hl19PxDBuYf613hAN0kdxlgGNubl20
	 89pL3N03JtyRpVx/b1GQtTMuslbvN75V8glsTVUvPzT91rqUasPM2Y8NoN9KKnqoWCSp2
	 wPwMzUM6W2pyxwpo9IEv3102MHUElF/nHpPAK2ZXCsQmDAYgj7Q9DC7gNTHkuZp/xq8fp
	 I+l3xM++Ujb2F5QUcagexj3lYBGx09ATnKbqSA3cwRtK0X25JoLAOEN9LJLEdhaX9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XzyrVM6a;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E337606A32E
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E337606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XzyrVM6a
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso424355f8f.1
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 03:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797594549; x=1798199349; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
        b=XzyrVM6a3CYpdCDlqPaiNbTk6PW8zgvq3whISmhn+8ux4nhYCKKTV0/n7WJzY1zJD3
         SeTRxQTnNzENPy8IbTXgXEZHF8QHdDe1/dZpNY6i+f4QD8YdkHQQdv+u8MQk9Rm72D7c
         hspUqrX7wW1dKVC8G2u6g8s/D098uNtM4I3fHCwMNxhB4hWHoAFlAfz7fDluhTtR6nck
         QZAD5t5kW6rosMvGAVbO+d67xLhkVZAhQ+QBA8m6NcaXsenhWd9+2pNmctKW8k/Ah4z+
         NQOlZ1q+QYpFdoTQHHlI7jjrcHvqpmQECd7mKBvYbmnW82ybk6ApKD7zD0Ff+x3P94UB
         gCPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594549; x=1798199349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED/rAaKVwPJEXm6eb/vDlWzfEbDm/7Ws0xspKtE2xRg=;
        b=AkLin39aVJ2U6SeGbg6z6CnBCqCvb093AVSmu53auZLbNyvAyLDZeH7FAu2EzTkD8R
         X58l6eoyFjh4ckI2J6/VGq/505c9c3jaLuXwD6KcWP22t1bUHLmreN7woLc4tHayR034
         Nk4oA3GFAVH5FnwOgIMEsPDZ8XPTHs9Pi5FiM14AUrc3JfHe+pZJw2678FWGwslnMw8m
         EKc38530kQSbkqSHVREKty4iNhqDxWVgm4CcIkXdHCMJq9Wj6znVMNw6/4By8ifl5ncO
         Jo/4+8Ymppwf1ttfmoSCAOsRHXSl8TmgCvehBpsbb8u4OqM5l8TESKVYdAxn+m47iAVD
         BcWg==
X-Gm-Message-State: AB4q+uFtzO9y80v4gqCNdvO0+7liXHmJKM7b0PhkN2dWah9PClIzV2iQ
	jnRWqSav3aw0SHPoloorVZojY/19fOYzXIaMuhGB1eqnEmRygYxMwzcjqylfGmdwelU=
X-Gm-Gg: AZFdTZdfGcz8hxkMbRZCUlTGLXRCxazzj2J3Bh3Kked6l9sZLslFe7v0wq0y9Jup+2y
	BjvCxRhX3u1kakG4uxsnD84ZihOOaZ7SCzm4yLQ8GIdRpNs3F7Ensi5XUuYRaHZGyp9Ai8a9kMB
	fwr3Wh51QMzHm9/u3JQDsQzlrMA0kotTfSMjw5PuUUDzgPOnqwrvqlBN9iclu8ykN1Whf4o6gcr
	A3blFM75g70PPYh/tbUieu9Ap4xO4YmT/AwugZA/aZqfbPMNs53tXysHyHiaK4+L4KStGi68Wf8
	od7KjCpLtlQ+O0Qsfh3BWhWpa0EmBlveHPNy47FN6l8sxyt3sg5yMRzYTcE5tvKFXTwNCeyXKrL
	+p0sk8Qbd4crNsNHhDX6laiAHBTBag9dgptYCZxZZgb7YeSBo108Ql0b13vqm1A/NGcYezJcIab
	NB8kC4LRJ86MlXnF98kZ/Evt2Wg0Sbyqq+LI4hUyaxj0gzeIjW4pzBfIdstwP277MbJw9zKdDvu
	P3lILG/QDV2UT1pYYgI6syuSOka1veUDoIoPjI5UgcTxLHFty1pXcNW5T0QSSAcIM2Vs8Yr3Mz7
	cTYB3BELSpkf2NHSIgsjFXLJgyFWrK5g8Rqm1fJw+A==
X-Received: by 2002:a5d:6f1c:0:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4eb81538202mr13623493f8f.2.1797594548601;
        Fri, 18 Dec 2026 03:49:08 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc78fd833sm7019069f8f.28.2026.12.18.03.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:49:08 -0800 (PST)
Date: Fri, 18 Dec 2026 14:49:04 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 1/5] KVM: arm64: vgic-its: Reset ->vgic_its_base on error
 path
Message-ID: <ayUdsCfAgaW64IKz@stanley.mountain>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <20261218-vgic-setup-v1-1-b4fac7ab895f@pereq.eu>
 <sashiko-outbox-277446@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-277446@kernel.org>

On Fri, Dec 18, 2026 at 11:31:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: vgic-its: premature vgic_its_base set/reset races
>   with readers
> --

Yep.  Fair.  I'll re-write this using Sashiko's proposed fix.

regards,
dan carpenter

