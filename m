Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407816;
	b=X//L0prEZS+C+HBghhueZSY94OjnEQywR9gDwKAJOmooDwRrA3/R8HzQ8KJ51ADoYUmh
	 n6dWN3ryOcz5kMxqnvOi+g/ljPKpyBFPiUYHlliwKfFplffrRj5bMLet/pX8wRIIwgk8s
	 eAisNnN4D8NQ/NRS8rcC6iVfP/puyn7j63ufcn7+Q9HiQ0N+YF9a5zVTVOXFeOPIG/ZY4
	 8RC4ciYi0fDIDJPMiMsRj/uk4t85LLko2QJPlSXgHsW8C3NM+Z5yW+GOmoRXP6/DLDVVn
	 yll4QOUXPG1hECIZkTfytjTXiZ3ZiAWZC3y5fVljz/F9irk8Nz5dTqV+3Jc3UJmYrtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
	b=dFEbTdApTC4cZpQW8AlkwcY/fMG4mHaNd+WDZkt+M4MLuitNKW2F/E6LdRLO5mSWpVBy
	 Cs5VB6dPVSPYzjjnSY9l7Pj6JSl3+BeUnUjrBiXO+RNYv2Ap3w3Q3ab2SFI3XGVmEajAZ
	 QOXLKvZATH+IkmHwGJYk73zwNk7P4mV/T8tnarqgf7GlDHxR1mQRA47YivSLF9q6zJjXV
	 3lb0CkCMJ00R99sqCtRNJVixY2JnlAOW/rSUrfvjacM/wOQRKhsEQ73sF8U26I9RlvRl+
	 h4hYpRa0dHjHRtK3rl1WqDXoV5JUSsf2PXJw5WA2r1G4jr60N6ToQCRY/BPm2S1JVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uR4g5pKB;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0449F606A32D
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 18:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0449F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uR4g5pKB
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso9979985e9.1
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 10:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407814; x=1797012614; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
        b=uR4g5pKB724Ip1Ei/3xwGub0XbI/Q8OIYYn1Z8sUB7f+xXxjIl6c7LBM6PZRQfZoUw
         MEzEVU3RePzyVoZnD3aYawezgXEddgZItvwOLcS3Z5rePjnvNMEgDtKS71s1XdDDVi1J
         re6Svfi0U9wiUfkeoYfWmPoPct6omafYOia+0W3Bjs2YqLME7/HOJaT4F54DZQPIMMsJ
         Yx9k1yZk3vcNC63oHvdt+47O4vfieWGQZ5dbiyF+y8Y5LuHqCjIWJxRNrTa1ZSfnuTHK
         T4Nhl9lnkYNoiVZX+HV9UlKvx6itb1iGVumr3FY5a/7Xgg+mD/KaUQaTjbH5L6htwieK
         UF7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407814; x=1797012614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCLtaTslrqw5ntrmp7LYaaaT+ZJKEh1oRk1s8vhOcLM=;
        b=qK8Yw126KyyFAA3ZRz/2wcdUANq5thFjHUK/AyqiAsamkAD3eHaNTsmL+Soi+TV90e
         7wdSPIjWfXtT0QFYNherFOFzZvVdOnrNTfoKBuWvPmPc3D0LCthRY+uEyt6RM6Tr6o1w
         z2bRDME48/R0A+UyaUvlpLSnsgn2+bTf0x24IaoLy3d2oApjzTAoQijfnd/PdQx8qVHL
         0N4RNCAYE7ym+3ybf1eFDxXCuLN/C1/fNG+YdUB+V9L49VmngVhUhfEYnLbeWsvcT1OJ
         5Dldyz3V7heE3rwYrcxhrpjOnplWtppgG7qPRf4j/f0frIKVrctn+4UrQP58E13k+kFy
         Yetg==
X-Forwarded-Encrypted: i=1; AL+hErHomTlBlElN+obj8yFsxFP5rVsUxCBGSGCh/7vM1MTzP+7/98hyiXSVbQJQmnxPWCjw8w+Ruic=@lists.linux.dev
X-Gm-Message-State: APuU4Z/h6KYDxAsGDEISEJdUPX0OodJkgTXy1wCodPlX/7IquKfNWSGU
	W61BpxziDZY6u/Cfmgq5iEILmfgw9WosE2W+hsyl+gp7+Ks9atV6nk5qdFPkqg==
X-Gm-Gg: AZFdTZcpu7jrxq/+Ymr35BE2JYMim+Ds+7IBbnJV1ZFqWTXvJ5N6ypTUxUqMxmN/LzS
	+t3qaaP5aikxgaYlvN0sr9Ka2HLksqwWAp4j5enG16evOQgLSiPNOu/NfPA84ud3X7reWsFqgU9
	rbH3UsAde8i0ZD8T08Lt8ZlObZj9NP5DOQuzC8NXs2nxIcNK6knX+0sbWffVRXVYma4rLgPUtt6
	34yLf1khjOwIkqKAZJtcsSwkh4boNa70Trhg//mGzVXS8Y+wUS1Xn5AkTL+KChg90r0ImV22oOD
	hcRyKllQTHb0gAxyG9bRovqxQTax5pS16uiB9Y0m9aEYMFgxMhjqh5kcnjsn9wIJiIq/HucKgGl
	+EZU4byMVJu03HMAs05ZiZYDV0+khNLJWyjwXd55kONFje5ENZhJ+fJ29P18awz7MBru9AfsAMa
	k487zPfBRX2sRTTzZQGkiBU5fQV7Lu22NXolmqTyX/HoSWBDztBYwmPZ5drGh+Yt831kgXI3DFG
	WF4Wur8EiB0gGguIB83J6SaNv+0+RW3t1Zu5aPcUE9ZWSHBfynHfUrNcZteN3rfpBbylxAKqimo
	4utTRNHb+a/J1Usoh8CNGfZbHHvxVgPuZOXf/X3hWLRTh0AJrTFg3VZHEQIkRt5RkKVF6bP8044
	53ci147bVlBHFA4uHWgX9mQ==
X-Received: by 2002:a05:600c:800e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bbeb8cb1f3mr52967305e9.18.1796407814292;
        Fri, 04 Dec 2026 10:10:14 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f8casm73670705e9.9.2026.12.04.10.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:10:13 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev
Subject: Re: [PATCH] tracing: Fix simple_ring_buffer writer moving onto the reader page
Date: Fri,  4 Dec 2026 19:10:01 +0100
Message-ID: <20261204181002.139529-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axL-tr9eWxTJAV_0@google.com>
References: <20261204164610.37936-1-parri.andrea@gmail.com> <axL-tr9eWxTJAV_0@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 05:56:06PM +0000, Vincent Donnefort wrote:
> On Fri, Dec 04, 2026 at 05:46:08PM +0100, Andrea Parri wrote:
> > simple_rb_move_tail() loads the page after the tail and, if it is the
> > head, moves the HEAD flag past it with a cmpxchg() on tail->link.next.

[...]

> Could you replace this with a concise, human-readable commit message without all
> the unnecessary churn, so this is actually reviewable?

Sure, I'll send a v2 with a short changelog.

> > C simple-rb-move-tail-reload-once
>
> Why do we need this if remote_test is enough to reproduce the issue?

We don't.  It only modelled why the READ_ONCE() reload needs no extra
barrier; I'll drop it from v2.

Thanks,
Andrea
