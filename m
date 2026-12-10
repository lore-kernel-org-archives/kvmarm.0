Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909150;
	b=oF4kdtX0O9gjeg8NqZFxa17pVF79C7LhtN6uR2glqzK6qIoZzpsjky9nJ6UJbeA0EdK2
	 4cKjV/p8ZWgP49RXpI4VXhJ8qjJVo/pkMYJdV2ByNebZYTcvu9Tj5rX/HOhlvAAtWj05s
	 4jwVAAFSGY8mbKUWzjU6POKAg5Wv5xAg4hBnaPQmm3M61OAZj/ezqP2t670JoO6WLzYp4
	 B6D6dqg/KaDIg01TyzUP3I9FMpFiIruOc1etr+DC9dhh8iXrp3LjbIX7PIBIfUImLavDl
	 qcUO6+PRtmdtdbrq5SwLTfMaPeGhnzSnQ3BhHz6qNIMafwXbzCc31m/iM+jmQSGPuFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909150;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=KqXYQLWGO7bYTzNmOsqZK6WfaYIQoATYQ7NIz7W3b3g=;
	b=peRez4fV6CzReyGwEWlnM2GQ03t0WZHUtqbirVoRtzmixMyEioTaSljFG6TzaN0+Rr9r
	 Kj0a18A9jBP1L+VeXrJuSggs1fk6cS+ezYvy50SiwgDpXFLq93kxCrKWIYuDJjL2BtsN7
	 H4H/OL7R9R4/rmnn0N2Kxp2X+TmfJydOPTsWaLYa4Ei5r/rig6inQfnOB31fqhdnGjQr+
	 CApWL8mwaWKP1NC8Jc6S3VgP/FQhtBY/5KLaBW1X1M/P2yGA46OwDIlvpMIpLw4LTHvRE
	 EK3h5JuWwaiNnsevea5jZzOqHLm1AH72mjMiMj/QOQ29HJgRUcIRdezMhUvgC1N3Hgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+4obVoT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9DB606A31D;
	Thu, 10 Dec 2026 13:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+4obVoT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C2B1F00A04;
	Thu, 10 Dec 2026 13:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909150;
	bh=KqXYQLWGO7bYTzNmOsqZK6WfaYIQoATYQ7NIz7W3b3g=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=M+4obVoTC4tkXiNA6tAVM1ouDOQxbequvGqyNYbKgnNeGtnMKkDmyvvj0b32xudOl
	 5Ax907me/IYi6gHO2UV8Ic2xOFSvfZ/k6CDDPtBFvCCKj3FlNQntjT1s/Cq8RToOsD
	 E2DDrlit7KNdnigLKSNiq0m3WaG4v/vwMgwVorsQNa9Hbi12oUWvHn8ZXMKov/xgiP
	 H+iZbOwndRlBuRSOiGkJcsJPbUWDk18NvyHZ66aDTpjUZ+Y/DbekSA8wdbZhgdnePO
	 Ow9Dg+rubrYoZIwVIzg2293RvWbivHc4fMUdalSOfs+vZ8vwE+pHUtDztUOnTp/848
	 DewDFxz/40TLw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id B287B1980058;
	Thu, 10 Dec 2026 08:25:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 08:25:47 -0500
X-ME-Sender: <xms:Wqgaa5Kt0OCVX_V0SQJuzvxcqBwTsIPncsJHHb18lfiSEPsUHhnobA>
    <xme:Wqgaa__m8a6AJM1srnnxUqav2XbQ-HrQqUfzHT4J888GmmVnijROgG2VxLc6svlrj
    4I9kF4BlphR34zKI_iri512tuLw9Thjy8MWAAjwhYr1AS5gX2hUG6xE>
X-ME-Proxy-Cause: dmFkZTFefvYbyWnmHq++WOssD1d6V2yD6Tz41tJF6fZfcsr5e3xwzxRMQVZKiaW7fCddyg
    LFPI8RUwsOfbMvjvU+oao6pFOFDPkWA59pV5aKryVSOQsIKgqDtF2hEE1K643zj0ZTZOZS
    7l/j/44cOP+FuoRmpk1f6EDJ1mN5wmpbjVJUw9ZRrPGoj017id/XE0jesbNo4hUchhYynP
    7oLamkcDa93nKwyIQ9WUfzDnWkPxGOjvmK0zWsR3RyxdE8LNPUgQ6G92NWHMng3GpSOvWm
    n/DgcYtOGE8JlWHsbUx8n6VIzNgn/PXCNqb0574POEBDx/QmWNTFyuHRbO3MX6Ko73k9WM
    KIHkcsQAmdVg6LWOE+ZNrwDWWaEem5x9tlwMeHXuRAqtWex60M2YVL4OGpd4lLzuDFhdR3
    YfVws/AFCBeByXX5zSzRXCaHM1ZA7IA8N9oS+n2QQlYAkL00DhXjqzepbGLv43USWcsVJX
    j/TnSDYBJ/rHT8KldAn2jBCnufhqPbV7cDB9sDwdKFoXF8Q4SwnxOAsXXazPzs7VbtWXXC
    f83gbnUVsX2xkc5hBNvK8hOVENzPbZ+ev5hEq6pZIznyKnoabg4donkqNOxPB9SrM0W6Bl
    CVNQTAcj3mGj6eUMEMTiIaEGUHUypFtkErKWNrpSvDL9RfpzuaC9W6d1agaw
X-ME-Proxy: <xmx:W6gaa1e48-_yNhMKhCDNttz-HW6Y0Qv5MhffOAbzo7k6CduE3ShWMw>
    <xmx:W6gaa9PEgPk7W5H8KPCAA5WQdeOf4MDOvWWNy5EOdjiTeOn9oAaocQ>
    <xmx:W6gaa1Lua4ERI0kFRUjqLw6r1i_1VcpiUSe5Q94gsxBTK5KCDFjt9g>
    <xmx:W6gaa9IiYsMjzfXLyZtJ1z0AV_P9GlLNZQbmbpEC_OFokhsdHa1k8w>
    <xmx:W6gaa_7PbBRDIZJwlyGB1FIJE_teGunhrUJhGvMcQEZexCWlwH8FpytW>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1677832A009E; Thu, 10 Dec 2026 08:25:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AHHpVWGqbINc
Date: Thu, 10 Dec 2026 14:25:05 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org
Message-Id: <c74729fb-5a15-49bc-8918-0b105b88b8d2@app.fastmail.com>
In-Reply-To: <sashiko-outbox-247532@kernel.org>
References: <20261203095703.655796-1-arnd@kernel.org>
 <20261203095703.655796-5-arnd@kernel.org> <sashiko-outbox-247532@kernel.org>
Subject: Re: [PATCH v3 4/4] kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 3, 2026, at 11:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
(64);
>> +
>> +	/*
>> +	 * Like LS64, LS64_ACCDATA requires both the feature to be
>> +	 * available in hardware, and the address to be on a device
>> +	 * capable of the transaction.
>> +	 * In addition, the device driver that has mapped the device
>> +	 * must have created a PASID that can be used as ACCDATA.
>> +	 *
>> +	 * For testing the ABI, check only that st64bv0 on a user
>> +	 * address gives the expected SIGBUS error when the instruction
>> +	 * is not enabled for this thread. If it was enabled, the
>> +	 * error status would be reported in 'st' instead of a signal,
>> +	 * but that can only be tested if a PASID is set for this thread.
>> +	 */
>> +	ign.sa_sigaction = ignore_signal;
>> +	ign.sa_flags = SA_SIGINFO | SA_RESTART;
>> +	sigemptyset(&ign.sa_mask);
>> +	sigaction(SIGBUS, &ign, &old);
>
> [Severity: Low]
> Does ls64_accdata_sigill() actually verify that SIGBUS with BUS_OBJERR is
> delivered?

It does not.

> If a kernel bug left SCTLR_EL1.EnAS0 enabled for threads without a PASID,
> st64bv0 would execute without raising SIGILL or SIGBUS and the test would
> silently pass.  Either verify SIGBUS with BUS_OBJERR when
> HWCAP3_LS64_ACCDATA is set, or update the comment to state that only the
> absence of SIGILL is checked.

I have updated the comment to match the code.

     Arnd
