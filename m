Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394235;
	b=yBrZxwNUzbJBYtYBMS6bHYJFcnDfKYGhldJpjGnM7RhJbtI89t1NBMFCkk7LBDebRVV/
	 vVfdxoWt+qpaic4aREx+AAX8AiGMKzl/f5pV5StypL5FLxNyiAMX+g6iSIiqAsq9Zs8JT
	 AFpziZJ/1T9zg+91JhHYIBDTtKwv9todDNM0DlXuFaHj6SZwCZ4pkqH5YUVK45jjt76IV
	 /fxxqXe39BsE93fNVKnwWMdunqYc/3VTNWFeVdl1+8eDkMqFh8HdC2eIHLousH04hKRjJ
	 OV986c0MIYi5v2ZF70uzKp7293c+ljeYRxx5TwrCgzqPHOOtHdcRBRwIJg0KWvb1aWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
	b=1ctwQ3ZIfo48YD8c/AapEQsATDZvZbQ5IaOxpH1WPzo4lJAhHSMb2Yy1Loni3TTQlwYh
	 ppY/d9LRJcBdrGHFA8Jmgqr7TcNLEn37m6U1pg0zTaP2i924zKpi3GEhv0rNpb5neYo8/
	 Nuc++TNT6lPNWz2yLstjzXpYFScYxZBgGgkhrPPUiCAayquT5KUsmT7wEv1mRkt9AKzDL
	 rYIFgUcPPTa2+LL5UlGRhLAZMmgVqa5MBaBKOxS/bA9IUVYsg0MRKccTc6i5mtV0yURu/
	 Mk9sCg9+dJot0HgNo5lFsxPQpWVy+CNUufB1CPfdmwrsd03UjgtyW6/xM6r4BztE5Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=N8nfSVJJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29A6606A33B
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 14:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29A6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=N8nfSVJJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso18012375e9.0
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 06:23:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796394233; x=1796999033; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
        b=N8nfSVJJDD4dVUpqhsvdisTr2206oNpRjs7zpNxGFAsyeHGzDnKHWn06DWZizqi5hr
         0SB/QtHZmpI8u5NCaPEylGNa8/LVea+ljmr4NsKs2XIvfwO61vSy8D6Y60VEH7ohHZQo
         0r9f+ej39VSb4hibz4wLTkGL+oBVlZ8BQnYg/DAwMjhAwnbOgkS5SvAPUnt5gZ/2WsBS
         AAHXgqFa7oiovHi3KHEl7D3EM96pv8RGiHQENNZobekfmK0NSZUvHoqUIc3HqrLUpb8D
         YQiPYlmHz8p82yHgtqeWUVlsVTnk+G/3djGxdpChWSzJYTRVUzi+EKxma2Cvk/rbHQVn
         a5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZNXpSurwJ8ExwzJ0YOpBmG4itrkHE6BlwYwn/iArIU=;
        b=maRw7lgHjEzSPf/IyYu2nW1tGrpimxGq3yURJmOTrTUeI3C5VYR1HZHExCZk05v+5i
         +rp3gwKIkxYUyqVlu8dsEPE44wJccDc5iZJdQDuxATRzOLkMIX2Cdl3xSdiuXT3lsW45
         K53J9MCn3M/Dc//kNNIE7oMSipVf4WXWup6qXNmthHoNKVom7KbsWrf4nXbaAk+mWaAY
         7kjydNWma22LIwPYcJkDb4uu5egu3uSBraks36UkEslviKO/mblTMN9ijQ0X1cXUPWJp
         fACcXUWKnzBJL4zBf1Lwzlq1E5jCPqcXVmR8LnoHh43QVSczgYY7EOW52TtdSdhEdU5S
         lfxw==
X-Gm-Message-State: APuU4Z/M9+8msPilofl2OELdKyys3aNfOnY4iTh2aTA4V2NvFRLZuIuX
	ahF6tVy4/8QXDKhMPj8F//UiLBU5r4Owqz3CEs8P/zi7ZBtujsVTwSokmwPO1M+qL8Q=
X-Gm-Gg: AZFdTZckoqUALr1PLWDVhIwR8QUMw1f1qr0327oXkg1PqHqJaInySAcL3QdzhdZWvhY
	9ZdHkKonTlBqVitYa2JVUN2W8TBNgM9CXWOhZR7GLm/bZ8g3F0SSn0RZNkD+AdS8Q6atvK5zQ6A
	JzKf1yYCdRR3k53/jSG9JH6WDpxwimRTatBFaEFhNmZvhB8RK6GLQk/IUdsTNlzhUV1kgzCzJfP
	V/FoLR0iB1hsf2w83eHod/F9kPGNjLRwBhNPdQK8z5zR1XjBqOXwKewde9919dC4qrq8fjhi3iM
	rtzqo7ThRL/A0827UcxO9At4/71Kt58RYKHkaDkAArtAl3w+UwLFahtnTtTxmEPQugCejlCtqdu
	8FBrDV7mziGFqF9gu2/WlPEeA2zsrJVJ7hYsO8xvyNm9sLUSOu8oNPrkM6pAganEjDXO5rPQcZz
	5xkolw9XkF92srtvdwy6PQlepogn+dxuTOvpbBz+HN4lpcFC4JjO+T/LRQ/tJQgOmvoRiHomrAx
	HQunsmW1b92Fg/3qNFwKMZhL6qKal3j7nXQjKvPkakYljby1lTxcGscywvXbKjHUh70UZpRDCYc
	zTkE1pIN+LLYEHsLvg==
X-Received: by 2002:a05:600c:3b19:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bbe1a07a7dmr136306105e9.17.1796394233111;
        Fri, 04 Dec 2026 06:23:53 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm5950141f8f.59.2026.12.04.06.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Date: Fri, 4 Dec 2026 17:23:49 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v4 8/9] KVM: arm64: nv: Re-inject a stored SError after
 the exit is handled
Message-ID: <axLM9R_R3wr70kL8@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-8-523921511673@pereq.eu>
 <sashiko-outbox-249495@kernel.org>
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
In-Reply-To: <sashiko-outbox-249495@kernel.org>

On Fri, Dec 04, 2026 at 09:22:06AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: arm64: premature SError flush on aborted KVM_RUN entry
> --

Sashiko makes a good point here.  I'm going to fix this one and the
selftest.  The earlier ones are low priority and the fix is bigger than
what I'm addressing in this patch series so I'm going to leave those as-is.

regards,
dan carpenter


