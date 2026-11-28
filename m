Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888106;
	b=LWqXs9p8RBmxo5WdSZsq41aH8iE7cJWkuVogm0iNG9ZH6sLdO4hPqhaIHDu7hqAmcP7V
	 z/pw1o3YvwjEClAwVRGFZThhmNG3RRxy+AysjTiYmNlMQvZBFFMH9/e93DNHk0daNTuPV
	 auZ0atPtU33g5y2QCJrn2+E5zdXjLZrWoZnEb84DShYBiXzTJtT4uhFQjvkHa7SttcGxG
	 6s0GZX+DBfvv2dY26YMrf48UiiEvYda9V75qzuOdPiT0CalWFfhFkV3E6+OD2772DBvwl
	 l/VuxdqddxKPs/eRDlcNFMJKEISYBvplYKtHreps4uYq03KOb3E6WXH6hblTEIbPUaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kHTvK5ksAZjYySl657YJbQ5M8KqYqNnwvC9XqqW7XLE=;
	b=xw70zxkK7mAIBsGbKjI9ORRvHX8ES19TAcKkolP64xTF8B9BYe4MpUlLVxDGgPi2epYY
	 4FHMUmqCGARR1leWYuc/EULHgVrYRfBmkUQHCp+9ngGXf2vzYEmCeo7n/qOd+uGd+oGEZ
	 sH7GQfSE1gyVU4wrBdBV5FHIPIEsGldeXIxpV7Zno2FLKdmx6nA2LemTZX0kRUJx1LYFC
	 pOSBH/bjpvsfXF0rl4fhCJkkyuq+oiRHh0S0OxMOtg780ssXMVDEYRxTXL7vY3cFbwG5k
	 +eS70aJaWviSqEW4PQdaCBqgRVSuQM+WID3dN7QfqSlXcN5RCtihN69jTvKTaa/Q2yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="fHpls4/o";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3B7606A321
	for <kvmarm@lists.linux.dev>; Sat, 28 Nov 2026 17:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3B7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=fHpls4/o
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so6421241f8f.3
        for <kvmarm@lists.linux.dev>; Sat, 28 Nov 2026 09:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1795888104; x=1796492904; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kHTvK5ksAZjYySl657YJbQ5M8KqYqNnwvC9XqqW7XLE=;
        b=fHpls4/o/HWiiwFo6jPpW8rKR8rvTQm8O3rHZVNnA7apZApDaxxb4WTsY5ADW0f7l4
         eQ0xhKFWxWbMrvw0oIXdMQ6xkMDDlq0X0OMsQyY1HKinpr6DBBFzyBZX0W0T967Q+BZp
         wlKE/++Oa4e2gDLRlNEmKR+SLV9OlbC/3a1VvO0Zt1QXSluZ8Pt54nmCN9WfYIGdzkVt
         FbSNNeRNTDnRRDVXZxbrIOabdtrzt/tC9MFBVZY6UxsLY4ht1OkWn0j78+w1dnDwJmdw
         peZefTULX2sp4URWYJDzS5U7JAEnmCPyE+CUAti1IDJvNr9yRAcRdijnoAr3zbacsO2a
         K0Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888104; x=1796492904;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kHTvK5ksAZjYySl657YJbQ5M8KqYqNnwvC9XqqW7XLE=;
        b=PSuVKFA+uq5NmvNLi0UxEwI4SHoB0ucTDUw46JJS1v5ujYONXRJzP7F336p73Zu5nX
         uKbasnkqAOQAvQjhVSa0S3fEyLQRxCuWgpUj3bO5eVu0zCStnskmpzbwI4ZJOJA2/3Sx
         TVXP/Gb5r0QWZS5KFuamUCu1u6fCRoKkb4fCdHFVz0ZdxnxhcHdEKp5FuR+eI+z4BA5s
         a7/+DZ7TzFrbnQvks9PttbYNNQSCBj3bZ75Wh6WhW6AP1ER+gVihS+/0s2VuT2EDuLSM
         g9DMOs1AqAhsIKD91bPbWmWiwd1en8CZ2ID/vm0c7CqGrIqAsP57uU5eaubrU3LWoWFA
         rYeQ==
X-Forwarded-Encrypted: i=1; AL+hErHenewil0MOnFEgDRZ2l/PKBJUfJAhbdTBLCEzhzcQvnsNKQD3aRykGQxZYEW2NPX4lZm1VsXU=@lists.linux.dev
X-Gm-Message-State: APuU4Z9S6e94URKGNDybOX6kkLyIOzT2kTWjBvuc3vU5NBeFqfV1NT5P
	Eu4YelCXX6W6+iLvApzO3V89b1H+OxBnMCG2X1OUIVBnnj8xGuOn68Frz+k8AWClTKY=
X-Gm-Gg: AZFdTZceVDDPdpcd+IdogquFCNCRG5QwTQtRYi2tchL/MzzWuSrfOHtu0DwL+sXdXMV
	Ebtcyj6fEID0Cg39L58qS2RxKGkOaWxdIv2zJzHc0d77ZrREKS9zbqJrLeHQR8noFVRfj9kngDX
	LhEZJFJatbIuMONOw5n0GxMTjmnkhfVVJMJhhzQDhqOrz10ARWKZO/HZwmpvNfuQZnR/Q6aZ2NI
	SvGgUJ28tnGNmr/DniDnFCYPVnvI6cORxoKcRkMrMQITGbrFOXnbwKHMBhOtC6nZDLEJo3zXtNO
	JyDDs78xDfbxmcfGqiP2jYvgKpkVOjebXYlEA8RGkhHJPLudNtWQ/fI0/ihjE/juy+R+QdE9oQi
	ezk7kjnAOgRSX/rOeXKPxpOr/bBgj/u0LD1g7HF7loD3CNMG7tR1XLFShCglmTI9I9MpjRvooKR
	JMHxumDm5sX/50xcdoEIYBick2sFFk2FIeI7sdDWqaKIjq2DpOb+Ew0Gxgz5Xs4MguxgvJ7yF/r
	vy5jeJheVnKksyZmertjmgo1t6N39xbIzMwfSe1QU/wQu8/4b44GhoEXjXpiwLHxIjOfdV4E0Da
	WYJAVYHlL1Y137c018COMacb46ply4N4Sm+/wlrg
X-Received: by 2002:a05:6000:2c05:b0:498:b92a:30b with SMTP id ffacd0b85a97d-4abb0c5d560mr55579642f8f.15.1795888103501;
        Sat, 28 Nov 2026 09:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm54873835f8f.44.2026.11.28.09.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:48:23 -0800 (PST)
Date: Sat, 28 Nov 2026 20:48:18 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Drop a pending MMIO access when injecting an
 unmasked SError
Message-ID: <awsT4s88vA58cZbY@stanley.mountain>
References: <20261127-serror-drop-mmio-v2-v1-1-96bd01bef6d8@pereq.eu>
 <20261128154250.3059937-1-fuad.tabba@linux.dev>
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
In-Reply-To: <20261128154250.3059937-1-fuad.tabba@linux.dev>

On Sat, Nov 28, 2026 at 03:42:50PM +0000, Fuad Tabba wrote:
> So I don't think the drop can be relied on, and I'd leave the code as
> it is. Could you instead make your selftest not depend on whether the
> access completes for a vcpu without EL2?

Sure, I'll change it back to that and send it next week.

regards,
dan carpenter
